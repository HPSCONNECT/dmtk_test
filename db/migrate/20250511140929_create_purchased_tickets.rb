class CreatePurchasedTickets < ActiveRecord::Migration[7.2]
  def change
    create_table :purchased_tickets do |t|
      t.references :company, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :ticket_count, null: false
      t.datetime :purchased_date, precision: nil, default: -> { 'CURRENT_TIMESTAMP' }, null: false
      t.boolean :status
      t.integer :price, null: false
      t.timestamps
    end
  end
end
