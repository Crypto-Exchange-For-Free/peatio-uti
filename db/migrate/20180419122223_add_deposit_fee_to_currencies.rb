# encoding: UTF-8
# frozen_string_literal: true

class AddDepositFeeToCurrencies < ActiveRecord::Migration[4.2]
  def change
    add_column :currencies, :deposit_fee, :decimal, after: :type, null: false, default: 0, precision: 34, scale: 18
  end
end
