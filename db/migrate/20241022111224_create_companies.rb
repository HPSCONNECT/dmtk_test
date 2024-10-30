class CreateCompanies < ActiveRecord::Migration[7.2]
  def change
    create_table :companies do |t|
      t.timestamps
      t.string :name, null: false
      t.integer :level, null: false
      t.integer :function, null: false
      t.boolean :demo_flag, null: false
      t.string :company_code, default: ""
    end
  end
end
