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

ActiveRecord::Schema[8.1].define(version: 2026_03_25_084916) do
  create_table "exercises", force: :cascade do |t|
    t.string "body_part", default: "その他", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_exercises_on_name", unique: true
  end

  create_table "workout_logs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "exercise_id", null: false
    t.date "performed_on", null: false
    t.datetime "updated_at", null: false
    t.index ["exercise_id", "performed_on"], name: "index_workout_logs_on_exercise_id_and_performed_on", unique: true
    t.index ["exercise_id"], name: "index_workout_logs_on_exercise_id"
  end

  create_table "workout_sets", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "reps"
    t.integer "set_number", null: false
    t.datetime "updated_at", null: false
    t.decimal "weight", precision: 6, scale: 2
    t.integer "workout_log_id", null: false
    t.index ["workout_log_id"], name: "index_workout_sets_on_workout_log_id"
  end

  add_foreign_key "workout_logs", "exercises"
  add_foreign_key "workout_sets", "workout_logs"
end
