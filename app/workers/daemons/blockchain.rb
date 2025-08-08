# encoding: UTF-8
# frozen_string_literal: true

module Workers
  module Daemons
    class Blockchain < Base
      class Runner
        attr_reader :ts, :thread

        def initialize(blockchain, ts)
          @blockchain = blockchain
          @ts = ts
          @thread = nil
        end
        
        def start
          @thread ||= Thread.new do
            bc_service = BlockchainService.new(@blockchain)
            Rails.logger.info { "Processing #{@blockchain.name} blocks." }

            loop do
              begin
                # Reset blockchain_service state.
                bc_service.reset!

                if @blockchain.reload.height + @blockchain.min_confirmations >= bc_service.latest_block_number
                  Rails.logger.info { "#{@blockchain.key}: Skip synchronization. No new blocks detected, height: #{@blockchain.height}, latest_block: #{bc_service.latest_block_number}." }
                  Rails.logger.info { "#{@blockchain.key}: Sleeping for 10 seconds" }
                  sleep(10)
                  next
                end

                from_block = @blockchain.height || 0
                spotStop = ["dogecoin","bitcoinv2"].include?(@blockchain.client) ? bc_service.latest_block_number : bc_service.latest_block_number - @blockchain.min_confirmations
                
                if bc_service.supports_process_blocks?
                  while from_block != spotStop
                    to_block = from_block + bc_service.max_concurrently_scan_block
                    to_block = to_block >= spotStop ? spotStop : to_block

                    Rails.logger.info { "#{@blockchain.key}: Started processing block number [#{from_block}:#{to_block}]." }
                    blocks_json = bc_service.process_blocks(from_block, to_block)
                    transactions_count = blocks_json.sum { |block_json| block_json.transactions.count }
                    Rails.logger.info { "Fetch #{transactions_count} transactions in block number [#{from_block}:#{to_block}]." }
                    bc_service.update_height(to_block)
                    Rails.logger.info { "#{@blockchain.key}: Finished processing block number [#{from_block}:#{to_block}]." }
                    from_block = to_block
                  end
                else
                  #(from_block..bc_service.latest_block_number).each do |block_id|
                  (from_block..spotStop).each do |block_id|
                    Rails.logger.info { "#{@blockchain.key}: Started processing block number #{block_id}." }
                    block_json = bc_service.process_block(block_id)
                    Rails.logger.info { "#{@blockchain.key}: Fetch #{block_json.transactions.count} transactions in block number #{block_id}." }
                    bc_service.update_height(block_id)
                    Rails.logger.info { "#{@blockchain.key}: Finished processing block number #{block_id}." }
                  end
                end
              rescue StandardError => e
                Rails.logger.warn { "#{@blockchain.key} Error: #{e}. Sleeping for 5 seconds" }
                break unless ["sol", "sui", "erigon_base"].include?(@blockchain.client)
                report_exception(e)
                Rails.logger.warn { "#{@blockchain.key} Error: #{e}. Sleeping for 10 seconds" }
                sleep (10)
              end
            end
          end
        end

        def stop
          @thread&.kill
        end
      end

      def run
        @runner_pool = ::Blockchain.active.each_with_object({}) do |b, pool|
          max_ts = [b.currencies.maximum(:updated_at), b.updated_at].compact.max.to_i

          logger.warn { "#{b.key}: Creating the runner" }
          pool[b.key] = Runner.new(b, max_ts).tap(&:start)
        end

        while running
          begin
            # Stop disabled blockchains runners first.
            (@runner_pool.keys - ::Blockchain.active.pluck(:key)).each do |b_key|
              logger.warn { "Stopping the runner for #{b_key} (blockchain is not active anymore)" }
              @runner_pool.delete(b_key).stop
            end

            # Recreate active blockchain runners by comparing runner &
            # maximum blockchain & currencies updated_at timestamp.
            ::Blockchain.active.each do |b|
              max_ts = [b.currencies.maximum(:updated_at), b.updated_at].compact.max.to_i

              if @runner_pool[b.key].blank?
                logger.warn { "Starting the new runner for #{b.key} (no runner found in pool)" }
                @runner_pool[b.key] = Runner.new(b, max_ts).tap(&:start)
              elsif @runner_pool[b.key].ts < max_ts
                logger.warn { "Recreating a runner for #{b.key} (#{Time.at(@runner_pool[b.key].ts)} < #{Time.at(max_ts)})" }
                @runner_pool.delete(b.key).stop
                @runner_pool[b.key] = Runner.new(b, max_ts).tap(&:start)
              else
                logger.warn { "The runner for #{b.key} is up to date (#{Time.at(@runner_pool[b.key].ts)} >= #{Time.at(max_ts)})" }
              end
            end

            logger.info { "Current runners timestamps:" }
            logger.info do
              @runner_pool.transform_values(&:ts)
            end

            # Check for blockchain config changes in 20 seconds.
            sleep 10

          rescue StandardError => e
            report_exception(e)
            Rails.logger.warn { "Error: #{e}. Sleeping for 20 seconds" }
            sleep(10)
          end
        end
      end

      def stop
        @running = false
        @runner_pool.each { |_bc_key, runner| runner.stop }
      end
    end
  end
end
