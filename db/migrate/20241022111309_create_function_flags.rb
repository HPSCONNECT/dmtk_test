class CreateFunctionFlags < ActiveRecord::Migration[7.2]
  def change
    create_table :function_flags do |t|
      t.timestamps
      t.boolean :can_dem_flag, default: true
      t.references :company, null: false, foreign_key: true
    end
  end
end
