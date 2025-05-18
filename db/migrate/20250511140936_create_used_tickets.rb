class CreateUsedTickets < ActiveRecord::Migration[7.2]
  def change
    create_table :used_tickets do |t|
      t.references :user, null: false, foreign_key: true
      t.references :company, null: false, foreign_key: true
      t.integer :ticket_count

      t.timestamps
    end
  end
end
