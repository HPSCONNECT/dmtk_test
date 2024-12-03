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

ActiveRecord::Schema[7.2].define(version: 2022_05_25_104929) do
  create_table "carriers", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.boolean "active_flag", default: true
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "computings", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "range", null: false
    t.integer "price", null: false
    t.integer "from", null: false
    t.integer "to", null: false
    t.string "port", default: "all"
    t.string "service", default: "all"
    t.bigint "carrier_id"
    t.bigint "free_calc_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["carrier_id"], name: "index_computings_on_carrier_id"
    t.index ["free_calc_id"], name: "index_computings_on_free_calc_id"
  end

  create_table "free_calcs", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.integer "free_day", null: false
    t.integer "calc_method", null: false
    t.integer "start_count", null: false
    t.integer "container_type", null: false
    t.string "port", default: "all"
    t.string "service", default: "all"
    t.bigint "carrier_id", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["carrier_id"], name: "index_free_calcs_on_carrier_id"
  end

  add_foreign_key "computings", "carriers"
  add_foreign_key "computings", "free_calcs"
  add_foreign_key "free_calcs", "carriers"
end
