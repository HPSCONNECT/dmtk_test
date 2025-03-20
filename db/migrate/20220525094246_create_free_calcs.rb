# Simple version use
class CreateFreeCalcs < ActiveRecord::Migration[7.2]
  def change
    create_table :free_calcs do |t|
      t.integer :free_day, null: false
      t.integer :calc_method, null: false
      t.integer :start_count, null: false
      t.integer :container_type, null: false
      t.string :port, default: "ALL"
      t.string :service, default: "ALL"
      t.boolean :is_dem, default: true
      t.references :carrier, null: false, foreign_key: true
      t.timestamps
    end
  end
end
