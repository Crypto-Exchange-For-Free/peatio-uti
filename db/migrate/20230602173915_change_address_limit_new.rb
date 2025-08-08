class ChangeAddressLimitNew < ActiveRecord::Migration[5.2]
    def change
      change_column :deposits, :address, :string, limit: 512
      change_column :withdraws, :rid, :string, limit: 512
      change_column :payment_addresses, :address, :string, limit: 512
    end
  end