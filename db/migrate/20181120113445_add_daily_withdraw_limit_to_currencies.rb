class AddDailyWithdrawLimitToCurrencies < ActiveRecord::Migration[4.2]
  def change
    rename_column :currencies, :quick_withdraw_limit, :withdraw_limit_24h
    add_column :currencies, :withdraw_limit_72h, :decimal, precision: 34, scale: 18, default: 0.0, null: false, after: :withdraw_limit_24h
  end
end
