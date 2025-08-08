class AddMinCollectionAmountToCurrencies < ActiveRecord::Migration[4.2]
  def change
    add_column :currencies, :min_collection_amount, :decimal, precision: 34, scale: 18, default: 0.0, null: false, after: :min_deposit_amount
  end
end
