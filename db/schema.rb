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

ActiveRecord::Schema[7.2].define(version: 2025_04_29_102224) do
  create_table "asset_types", force: :cascade do |t|
    t.string "name"
    t.string "symbol"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "assets", force: :cascade do |t|
    t.integer "asset_type_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["asset_type_id"], name: "index_assets_on_asset_type_id"
    t.index ["user_id"], name: "index_assets_on_user_id"
  end

  create_table "transactions", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "asset_id", null: false
    t.decimal "quantity"
    t.integer "purchase_price_cents"
    t.decimal "new_asset_value", precision: 15, scale: 2
    t.decimal "previous_total_value", precision: 15, scale: 2
    t.decimal "new_total_value", precision: 15, scale: 2
    t.decimal "previous_total_quantity", precision: 15, scale: 2
    t.decimal "new_total_quantity", precision: 15, scale: 2
    t.datetime "transaction_at", null: false
    t.string "transaction_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "previous_profit_loss", precision: 6, scale: 2
    t.decimal "profit_loss", precision: 6, scale: 2
    t.decimal "market_price", precision: 6, scale: 2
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

  add_foreign_key "assets", "asset_types"
  add_foreign_key "assets", "users"
end
