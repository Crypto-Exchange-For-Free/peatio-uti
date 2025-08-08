# frozen_string_literal: true

class MakeAmountsDecimal18Places < ActiveRecord::Migration[5.2]
    def change
      # Accounts
      change_column :accounts, :balance, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      change_column :accounts, :locked, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      # Assets
      change_column :assets, :debit, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      change_column :assets, :credit, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      # Currencies
      change_column :currencies, :deposit_fee, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      change_column :currencies, :min_deposit_amount, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      change_column :currencies, :min_collection_amount, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      change_column :currencies, :withdraw_fee, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      change_column :currencies, :min_withdraw_amount, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      change_column :currencies, :withdraw_limit_24h, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      change_column :currencies, :withdraw_limit_72h, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      # Deposits
      change_column :deposits, :amount, :decimal,
                    precision: 34, scale: 18, null: false
      change_column :deposits, :fee, :decimal,
                    precision: 34, scale: 18, null: false
      # Expenses
      change_column :expenses, :debit, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      change_column :expenses, :credit, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      # Liabilities
      change_column :liabilities, :debit, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      change_column :liabilities, :credit, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      # Wallets
      change_column :wallets, :max_balance, :decimal,
                    precision: 34, scale: 18, null: false,
                    default: '0.000000000000000000'
      # Withdraws
      change_column :withdraws, :amount, :decimal,
                    precision: 34, scale: 18, null: false
      change_column :withdraws, :fee, :decimal,
                    precision: 34, scale: 18, null: false
      change_column :withdraws, :sum, :decimal,
                    precision: 34, scale: 18, null: false
    end
  end