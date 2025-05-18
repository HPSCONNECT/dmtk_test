class CreateCompanies < ActiveRecord::Migration[7.2]
  def change
    create_table :companies do |t|
      t.string :name, null: false
      t.string :phone_number, null: false
      t.string :address, null: false
      t.integer :contract_plan, null: false
      t.boolean :block_flag, default: false
      t.boolean :domestic_flag, null: false

      t.timestamps
    end
  end
end
