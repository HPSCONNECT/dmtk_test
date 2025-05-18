class CreateUsedTickets < ActiveRecord::Migration[7.2]
  def change
    create_table :used_tickets do |t|
      t.references :company, null: false, foreign_key: true
      t.datetime :used_date, precision: nil, default: -> { 'CURRENT_TIMESTAMP' }, null: false
      t.timestamps
    end
  end
end
