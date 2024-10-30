class CreateDemContracts < ActiveRecord::Migration[7.2]
  def change
    create_table :dem_contracts do |t|
      t.timestamps
      t.integer :carrier_code, null: false
      t.integer :container, null: false
      t.integer :inumber, null: false
      t.integer :free_time, null: false
      t.integer :calculate, null: false
      t.boolean :is_condition, default: false
      t.references :dem_client, null: false, foreign_key: true
    end
  end
end
