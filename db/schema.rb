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

ActiveRecord::Schema[8.0].define(version: 2025_10_01_141420) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "bookings", force: :cascade do |t|
    t.bigint "lead_id", null: false
    t.date "scheduled_date", null: false
    t.time "scheduled_time"
    t.integer "status", default: 0, null: false
    t.text "notes"
    t.datetime "completed_at"
    t.string "technician_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lead_id", "status"], name: "index_bookings_on_lead_id_and_status"
    t.index ["lead_id"], name: "index_bookings_on_lead_id"
    t.index ["scheduled_date"], name: "index_bookings_on_scheduled_date"
    t.index ["status"], name: "index_bookings_on_status"
  end

  create_table "buildings", force: :cascade do |t|
    t.string "name"
    t.string "address"
    t.string "city"
    t.string "state"
    t.string "zip_code"
    t.boolean "available"
    t.decimal "latitude"
    t.decimal "longitude"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "customers", force: :cascade do |t|
    t.bigint "lead_id", null: false
    t.string "plan", null: false
    t.decimal "monthly_fee", precision: 10, scale: 2, null: false
    t.date "start_date", null: false
    t.integer "status", default: 0, null: false
    t.date "end_date"
    t.text "cancellation_reason"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lead_id"], name: "index_customers_on_lead_id", unique: true
    t.index ["start_date"], name: "index_customers_on_start_date"
    t.index ["status"], name: "index_customers_on_status"
  end

  create_table "leadlogs", force: :cascade do |t|
    t.bigint "lead_id", null: false
    t.bigint "user_id", null: false
    t.text "content", null: false
    t.string "log_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_leadlogs_on_created_at"
    t.index ["lead_id", "created_at"], name: "index_leadlogs_on_lead_id_and_created_at"
    t.index ["lead_id"], name: "index_leadlogs_on_lead_id"
    t.index ["log_type"], name: "index_leadlogs_on_log_type"
    t.index ["user_id"], name: "index_leadlogs_on_user_id"
  end

  create_table "leads", force: :cascade do |t|
    t.string "first_name"
    t.string "last_name"
    t.string "email"
    t.string "phone"
    t.bigint "building_id", null: false
    t.integer "stage"
    t.string "interested_plan"
    t.datetime "created_at_stage"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["building_id"], name: "index_leads_on_building_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.boolean "admin"
    t.string "first_name"
    t.string "last_name"
    t.boolean "active"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "bookings", "leads"
  add_foreign_key "customers", "leads"
  add_foreign_key "leadlogs", "leads"
  add_foreign_key "leadlogs", "users"
  add_foreign_key "leads", "buildings"
end
