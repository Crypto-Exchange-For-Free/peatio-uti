class AddIndexPaymentAddresses < ActiveRecord::Migration[5.2]
  def change
    add_index :payment_addresses, :address, name: 'index_payment_addresses_on_address'
  end
end
