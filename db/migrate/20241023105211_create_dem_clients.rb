class CreateDemClients < ActiveRecord::Migration[7.2]
  def change
    create_table :dem_clients do |t|
      t.timestamps
      t.string :name, null: false
      t.references :company, null: false, foreign_key: true
      t.boolean :publish_flag, default: true
      t.integer :inumber, null: false
    end
  end
end
