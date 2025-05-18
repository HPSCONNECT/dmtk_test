class CreateBlackLists < ActiveRecord::Migration[7.2]
  def change
    create_table :black_lists do |t|
      t.timestamps
      t.string :ip, null: false
      t.string :domain, null: false
      t.string :reason, null: false
    end
  end
end
