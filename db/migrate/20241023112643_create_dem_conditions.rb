class CreateDemConditions < ActiveRecord::Migration[7.2]
  def change
    create_table :dem_conditions do |t|
      t.timestamps
      t.string :term, null: false
      t.string :option, null: false
      t.integer :inumber, default: 0
      t.references :dem_contract, null: false, foreign_key: true
    end
    add_index :dem_conditions, :term
  end
end
