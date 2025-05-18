class CreateUsedUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :used_users do |t|
      t.references :user, null: false, foreign_key: true
      t.references :used_ticket, null: false, foreign_key: true
      t.timestamps
    end
  end
end
