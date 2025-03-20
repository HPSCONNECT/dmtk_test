# Simple version use
class CreateComputings < ActiveRecord::Migration[7.2]
  def change
    create_table :computings do |t|
      t.string :range, null: false
      t.integer :price, null: false
      t.integer :from, null: false
      t.integer :to, null: false
      t.string :port, default: "ALL"
      t.string :service, default: "ALL"
      t.references :free_calc, foreign_key: true
      t.timestamps
    end
  end
end
