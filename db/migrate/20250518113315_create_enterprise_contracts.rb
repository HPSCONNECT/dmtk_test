class CreateEnterpriseContracts < ActiveRecord::Migration[7.2]
  def change
    create_table :enterprise_contracts do |t|
      t.references :company, null: false, foreign_key: true
      t.integer :valid_months, default: 0
      t.datetime :applied_at, precision: nil, default: -> { 'CURRENT_TIMESTAMP' }, null: false
      t.datetime :effective_from, precision: nil, default: -> { 'CURRENT_TIMESTAMP' }, null: false
      t.datetime :effective_to, precision: nil, default: -> { 'CURRENT_TIMESTAMP' }, null: false
      t.boolean :valid_flag, default: false
      t.integer :ip_num, default: 0
      t.integer :charge_by, default: 0
      t.integer :price, default: 0
      t.timestamps
    end
  end
end
