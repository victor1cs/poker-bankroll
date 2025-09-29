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

ActiveRecord::Schema[8.0].define(version: 2025_09_23_230314) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "bankroll_entries", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "bankroll_id", null: false
    t.bigint "tournament_id"
    t.string "entry_type"
    t.decimal "amount"
    t.text "description"
    t.datetime "entry_date"
    t.text "notes"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "position"
    t.integer "players_count"
    t.decimal "prize_won", precision: 10, scale: 2
    t.index ["bankroll_id", "created_at"], name: "index_bankroll_entries_on_bankroll_id_and_created_at"
    t.index ["bankroll_id"], name: "index_bankroll_entries_on_bankroll_id"
    t.index ["entry_type"], name: "index_bankroll_entries_on_entry_type"
    t.index ["status"], name: "index_bankroll_entries_on_status"
    t.index ["tournament_id", "entry_type"], name: "index_bankroll_entries_on_tournament_id_and_entry_type"
    t.index ["tournament_id"], name: "index_bankroll_entries_on_tournament_id"
    t.index ["user_id", "entry_date"], name: "index_bankroll_entries_on_user_id_and_entry_date"
    t.index ["user_id"], name: "index_bankroll_entries_on_user_id"
  end

  create_table "bankrolls", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.decimal "initial_amount"
    t.decimal "current_balance"
    t.string "currency"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_bankrolls_on_user_id"
  end

  create_table "organizations", force: :cascade do |t|
    t.string "name", null: false
    t.string "cnpj"
    t.string "website"
    t.string "email"
    t.text "description"
    t.string "organization_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cnpj"], name: "index_organizations_on_cnpj", unique: true
    t.index ["name"], name: "index_organizations_on_name"
    t.index ["organization_type"], name: "index_organizations_on_organization_type"
  end

  create_table "series", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.datetime "start_date"
    t.datetime "end_date"
    t.string "status", default: "upcoming"
    t.boolean "is_online", default: false
    t.string "location"
    t.bigint "organization_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_series_on_organization_id"
    t.index ["start_date", "end_date"], name: "index_series_on_start_date_and_end_date"
    t.index ["status"], name: "index_series_on_status"
  end

  create_table "tournaments", force: :cascade do |t|
    t.bigint "user_id"
    t.string "name"
    t.text "description"
    t.decimal "buy_in"
    t.decimal "prize_pool"
    t.integer "position"
    t.integer "players_count"
    t.datetime "date"
    t.string "tournament_type"
    t.string "local"
    t.string "game_type"
    t.string "format"
    t.string "status"
    t.decimal "prize_won"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "access_type", default: "user_private"
    t.bigint "series_id"
    t.bigint "organization_id"
    t.index ["access_type", "date"], name: "index_tournaments_on_access_type_and_date"
    t.index ["access_type"], name: "index_tournaments_on_access_type"
    t.index ["organization_id"], name: "index_tournaments_on_organization_id"
    t.index ["series_id"], name: "index_tournaments_on_series_id"
    t.index ["status"], name: "index_tournaments_on_status"
    t.index ["tournament_type"], name: "index_tournaments_on_tournament_type"
    t.index ["user_id", "date"], name: "index_tournaments_on_user_id_and_date"
    t.index ["user_id"], name: "index_tournaments_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "bankroll_entries", "bankrolls"
  add_foreign_key "bankroll_entries", "tournaments"
  add_foreign_key "bankroll_entries", "users"
  add_foreign_key "bankrolls", "users"
  add_foreign_key "series", "organizations"
  add_foreign_key "tournaments", "organizations"
  add_foreign_key "tournaments", "series"
  add_foreign_key "tournaments", "users"
end
