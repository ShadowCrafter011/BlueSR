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

ActiveRecord::Schema[8.1].define(version: 2026_12_30_123634) do
  create_table "amount_trolls", force: :cascade do |t|
    t.string "username"
    t.integer "amount"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["username"], name: "index_amount_trolls_on_username", unique: true
  end

  create_table "broken_rods", force: :cascade do |t|
    t.string "username"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["username"], name: "index_broken_rods_on_username", unique: true
  end

  create_table "custom_fishes", force: :cascade do |t|
    t.string "answer"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "fish_type", default: 0
  end

  create_table "fish_commands", force: :cascade do |t|
    t.string "username"
    t.integer "amount"
    t.integer "custom_fish_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["custom_fish_id"], name: "index_fish_commands_on_custom_fish_id"
    t.index ["username"], name: "index_fish_commands_on_username"
  end

  create_table "rickroll_trolls", force: :cascade do |t|
    t.string "username"
    t.integer "offset", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["username"], name: "index_rickroll_trolls_on_username", unique: true
  end

  create_table "rickrolls", force: :cascade do |t|
    t.string "word"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "settings", force: :cascade do |t|
    t.string "var", null: false
    t.text "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["var"], name: "index_settings_on_var", unique: true
  end

  create_table "text_trolls", force: :cascade do |t|
    t.string "username"
    t.string "answer"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["username"], name: "index_text_trolls_on_username", unique: true
  end

  add_foreign_key "fish_commands", "custom_fishes"
end
