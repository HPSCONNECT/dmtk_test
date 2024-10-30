# frozen_string_literal: true

class DeviseCreateUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      ## Devise系以外のカラム
      t.references :company, foreign_key: true
      t.string :contact_name, null: false
      t.string :dept, default: ""
      t.string :phone, default: ""
      t.boolean :demo_flag, default: false
      t.string :login, null: false
      t.text :memo, null: true

      ## Database authenticatable
      t.string :email,              null: false, default: ""
      t.string :encrypted_password, null: false, default: ""

      ## Recoverable
      t.string   :reset_password_token
      t.datetime :reset_password_sent_at

      ## Rememberable
      t.datetime :remember_created_at

      # アカウントロック
      t.integer  :failed_attempts, default: 0, null: false
      t.string   :unlock_token # Only if unlock strategy is :email or :both
      t.datetime :locked_at

      # セッション管理
      t.datetime :last_sign_in_at
      t.datetime :current_sign_in_at
      t.integer  :sign_in_count, default: 0, null: false

      # 二段階認証
      t.string   :otp_secret
      t.boolean  :otp_required_for_login, default: false

      t.timestamps null: false
    end

    add_index :users, :email,                unique: true
    add_index :users, :reset_password_token, unique: true
    add_index :users, :unlock_token,         unique: true
  end
end
