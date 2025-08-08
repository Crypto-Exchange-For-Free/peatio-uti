class AddMinDepositAmountToCurrencies < ActiveRecord::Migration[4.2]
  def change
    add_column :currencies, :min_deposit_amount, :decimal, precision: 34, scale: 18, default: 0.0, null: false, after: :quick_withdraw_limit
  end
end
