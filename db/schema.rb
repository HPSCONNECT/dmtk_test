# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2024_10_23_114634) do
  create_table "admins", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "admin_name", default: "", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_admins_on_email", unique: true
    t.index ["reset_password_token"], name: "index_admins_on_reset_password_token", unique: true
  end

  create_table "companies", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name", null: false
    t.integer "level", null: false
    t.integer "function", null: false
    t.boolean "demo_flag", null: false
    t.string "company_code", default: ""
  end

  create_table "dem_clients", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name", null: false
    t.bigint "company_id", null: false
    t.boolean "publish_flag", default: true
    t.integer "inumber", null: false
    t.index ["company_id"], name: "index_dem_clients_on_company_id"
  end

  create_table "dem_conditions", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "term", null: false
    t.string "option", null: false
    t.integer "inumber", default: 0
    t.bigint "dem_contract_id", null: false
    t.index ["dem_contract_id"], name: "index_dem_conditions_on_dem_contract_id"
    t.index ["term"], name: "index_dem_conditions_on_term"
  end

  create_table "dem_contracts", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "carrier_code", null: false
    t.integer "container", null: false
    t.integer "inumber", null: false
    t.integer "free_time", null: false
    t.integer "calculate", null: false
    t.boolean "is_condition", default: false
    t.bigint "dem_client_id", null: false
    t.index ["dem_client_id"], name: "index_dem_contracts_on_dem_client_id"
  end

  create_table "dem_tariffs", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "from", null: false
    t.integer "to", null: false
    t.integer "section", null: false
    t.integer "price", null: false
    t.bigint "dem_contract_id"
    t.bigint "dem_condition_id"
    t.index ["dem_condition_id"], name: "index_dem_tariffs_on_dem_condition_id"
    t.index ["dem_contract_id"], name: "index_dem_tariffs_on_dem_contract_id"
  end

  create_table "function_flags", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "can_dem_flag", default: true
    t.bigint "company_id", null: false
    t.index ["company_id"], name: "index_function_flags_on_company_id"
  end

  create_table "users", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "company_id"
    t.string "contact_name", null: false
    t.string "dept", default: ""
    t.string "phone", default: ""
    t.boolean "demo_flag", default: false
    t.string "login", null: false
    t.text "memo"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "failed_attempts", default: 0, null: false
    t.string "unlock_token"
    t.datetime "locked_at"
    t.datetime "last_sign_in_at"
    t.datetime "current_sign_in_at"
    t.integer "sign_in_count", default: 0, null: false
    t.string "otp_secret"
    t.boolean "otp_required_for_login", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_users_on_company_id"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["unlock_token"], name: "index_users_on_unlock_token", unique: true
  end

  add_foreign_key "dem_clients", "companies"
  add_foreign_key "dem_conditions", "dem_contracts"
  add_foreign_key "dem_contracts", "dem_clients"
  add_foreign_key "dem_tariffs", "dem_conditions"
  add_foreign_key "dem_tariffs", "dem_contracts"
  add_foreign_key "function_flags", "companies"
  add_foreign_key "users", "companies"
end
