class CreateOpenedIps < ActiveRecord::Migration[7.2]
  def change
    create_table :opened_ips do |t|
      t.references :enterprise_contract, null: false, foreign_key: true
      t.string :ip_address, null: false
      t.timestamps
    end
  end
end
