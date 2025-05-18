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

ActiveRecord::Schema[7.2].define(version: 2025_05_14_134402) do
  create_table "black_lists", charset: "utf8", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "ip", null: false
    t.string "domain", null: false
    t.string "reason", null: false
  end

  create_table "carriers", charset: "utf8", force: :cascade do |t|
    t.string "name", null: false
    t.boolean "active_flag", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "companies", charset: "utf8", force: :cascade do |t|
    t.string "name", null: false
    t.string "phone_number", null: false
    t.string "address", null: false
    t.integer "contract_plan", null: false
    t.boolean "block_flag", default: false
    t.boolean "domestic_flag", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "company_ips", charset: "utf8", force: :cascade do |t|
    t.string "ip"
    t.bigint "company_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_company_ips_on_company_id"
  end

  create_table "computings", charset: "utf8", force: :cascade do |t|
    t.string "range", null: false
    t.integer "price", null: false
    t.integer "from", null: false
    t.integer "to", null: false
    t.string "port", default: "ALL"
    t.string "service", default: "ALL"
    t.bigint "free_calc_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["free_calc_id"], name: "index_computings_on_free_calc_id"
  end

  create_table "free_calcs", charset: "utf8", force: :cascade do |t|
    t.integer "free_day", null: false
    t.integer "calc_method", null: false
    t.integer "start_count", null: false
    t.integer "container_type", null: false
    t.string "port", default: "ALL"
    t.string "service", default: "ALL"
    t.boolean "is_dem", default: true
    t.bigint "carrier_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["carrier_id"], name: "index_free_calcs_on_carrier_id"
  end

  create_table "guest_ips", charset: "utf8", force: :cascade do |t|
    t.string "ip_address", null: false
    t.datetime "accessed_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ip_address", "accessed_at"], name: "index_guest_ips_on_ip_address_and_accessed_at"
    t.index ["ip_address"], name: "index_guest_ips_on_ip_address"
  end

  create_table "purchased_tickets", charset: "utf8", force: :cascade do |t|
    t.bigint "company_id", null: false
    t.bigint "user_id", null: false
    t.integer "ticket_count", null: false
    t.datetime "purchased_date", precision: nil, default: -> { "CURRENT_TIMESTAMP" }, null: false
    t.boolean "status"
    t.integer "price", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_purchased_tickets_on_company_id"
    t.index ["user_id"], name: "index_purchased_tickets_on_user_id"
  end

  create_table "used_tickets", charset: "utf8", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "company_id", null: false
    t.integer "ticket_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_used_tickets_on_company_id"
    t.index ["user_id"], name: "index_used_tickets_on_user_id"
  end

  create_table "users", charset: "utf8", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "confirmation_sent_at"
    t.string "full_name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "company_id", null: false
    t.index ["company_id"], name: "index_users_on_company_id"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "company_ips", "companies"
  add_foreign_key "computings", "free_calcs"
  add_foreign_key "free_calcs", "carriers"
  add_foreign_key "purchased_tickets", "companies"
  add_foreign_key "purchased_tickets", "users"
  add_foreign_key "used_tickets", "companies"
  add_foreign_key "used_tickets", "users"
  add_foreign_key "users", "companies"
end
