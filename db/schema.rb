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

ActiveRecord::Schema[8.0].define(version: 2025_11_07_101138) do
  create_table "categories", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.string "color"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_categories_on_name", unique: true
  end

  create_table "comments", force: :cascade do |t|
    t.integer "risk_id", null: false
    t.integer "user_id", null: false
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["risk_id", "created_at"], name: "index_comments_on_risk_id_and_created_at"
    t.index ["risk_id"], name: "index_comments_on_risk_id"
    t.index ["user_id"], name: "index_comments_on_user_id"
  end

  create_table "departments", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_departments_on_name", unique: true
  end

  create_table "mitigation_actions", force: :cascade do |t|
    t.integer "risk_id", null: false
    t.string "title", null: false
    t.text "description", null: false
    t.string "status", default: "pending", null: false
    t.date "due_date", null: false
    t.integer "assigned_to_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["assigned_to_id"], name: "index_mitigation_actions_on_assigned_to_id"
    t.index ["due_date"], name: "index_mitigation_actions_on_due_date"
    t.index ["risk_id", "status"], name: "index_mitigation_actions_on_risk_id_and_status"
    t.index ["risk_id"], name: "index_mitigation_actions_on_risk_id"
    t.index ["status"], name: "index_mitigation_actions_on_status"
  end

  create_table "risks", force: :cascade do |t|
    t.string "title", null: false
    t.text "description", null: false
    t.string "status", default: "identified", null: false
    t.string "severity", null: false
    t.string "likelihood", null: false
    t.text "impact", null: false
    t.integer "owner_id", null: false
    t.integer "category_id", null: false
    t.integer "department_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_risks_on_category_id"
    t.index ["department_id", "status"], name: "index_risks_on_department_id_and_status"
    t.index ["department_id"], name: "index_risks_on_department_id"
    t.index ["owner_id"], name: "index_risks_on_owner_id"
    t.index ["severity"], name: "index_risks_on_severity"
    t.index ["status"], name: "index_risks_on_status"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "role"
    t.integer "department_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_users_on_department_id"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "comments", "risks"
  add_foreign_key "comments", "users"
  add_foreign_key "mitigation_actions", "risks"
  add_foreign_key "mitigation_actions", "users", column: "assigned_to_id"
  add_foreign_key "risks", "categories"
  add_foreign_key "risks", "departments"
  add_foreign_key "risks", "users", column: "owner_id"
end
