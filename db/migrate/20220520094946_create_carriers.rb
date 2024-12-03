# Simple version use
class CreateCarriers < ActiveRecord::Migration[5.2]
  def change
    create_table :carriers do |t|
      t.string :name, null: false
      t.boolean :active_flag, default: 1
      t.timestamps
    end
  end
end
