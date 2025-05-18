class CreatePurchasedUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :purchased_users do |t|
      t.references :user, null: false, foreign_key: true
      t.references :purchased_ticket, null: false, foreign_key: true
      t.timestamps
    end
  end
end
