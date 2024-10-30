class CreateDemTariffs < ActiveRecord::Migration[7.2]
  def change
    create_table :dem_tariffs do |t|
      t.timestamps
      t.integer :from, null: false
      t.integer :to, null: false
      t.integer :section, null: false
      t.integer :price, null: false
      t.references :dem_contract, null: true, foreign_key: true
      t.references :dem_condition, null: true, foreign_key: true
    end
  end
end
