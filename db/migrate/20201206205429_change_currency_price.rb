class ChangeCurrencyPrice < ActiveRecord::Migration[5.2]
  def up
    Currency.find_each do |c|
      c.update(price: 1) if c.price.blank?
    end
    change_column :currencies, :price, :decimal, precision: 34, scale: 18, null: false, default: 1.0
  end

  def down
    change_column :currencies, :price, :decimal, precision: 34, scale: 18
  end
end
