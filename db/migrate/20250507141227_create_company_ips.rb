class CreateCompanyIps < ActiveRecord::Migration[7.2]
  def change
    create_table :company_ips do |t|
      t.string :ip
      t.references :company, null: false, foreign_key: true

      t.timestamps
    end
  end
end
