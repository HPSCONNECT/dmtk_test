class CreateGuestIps < ActiveRecord::Migration[7.2]
  def change
    create_table :guest_ips do |t|
      t.string :ip_address, null: false
      t.datetime :accessed_at, null: false

      t.timestamps
    end

    add_index :guest_ips, :ip_address
    add_index :guest_ips, [ :ip_address, :accessed_at ]
  end
end
