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

ActiveRecord::Schema[8.0].define(version: 2025_08_18_095645) do
  create_table "assign_courses", force: :cascade do |t|
    t.string "course_id"
    t.string "batch_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "semester_id"
  end

  create_table "course_enrollments", force: :cascade do |t|
    t.integer "student_info_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "assign_course_id", null: false
    t.index ["assign_course_id"], name: "index_course_enrollments_on_assign_course_id"
    t.index ["student_info_id"], name: "index_course_enrollments_on_student_info_id"
  end

  create_table "courses", force: :cascade do |t|
    t.string "course_id"
    t.string "title"
    t.text "description"
    t.string "semester"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "fee_paids", force: :cascade do |t|
    t.integer "semester_id", null: false
    t.string "registration_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["semester_id"], name: "index_fee_paids_on_semester_id"
  end

  create_table "instructor_infos", force: :cascade do |t|
    t.string "first_name"
    t.string "last_name"
    t.string "phone"
    t.string "address"
    t.string "department"
    t.string "batch_number"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["batch_number"], name: "index_instructor_infos_on_batch_number", unique: true
    t.index ["user_id"], name: "index_instructor_infos_on_user_id"
  end

  create_table "posts", force: :cascade do |t|
    t.string "title"
    t.text "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "results", force: :cascade do |t|
    t.integer "enrollment_id"
    t.integer "obtained_marks"
    t.integer "total_marks"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "semesters", force: :cascade do |t|
    t.string "title", null: false
    t.date "start_date", null: false
    t.date "end_date", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["end_date"], name: "index_semesters_on_end_date", unique: true
    t.index ["start_date"], name: "index_semesters_on_start_date", unique: true
    t.index ["title"], name: "index_semesters_on_title", unique: true
  end

  create_table "student_infos", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "first_name"
    t.string "last_name"
    t.string "phone"
    t.string "address"
    t.string "semester"
    t.string "registration_no"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_student_infos_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "role"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "course_enrollments", "assign_courses"
  add_foreign_key "course_enrollments", "student_infos"
  add_foreign_key "fee_paids", "semesters"
  add_foreign_key "instructor_infos", "users"
  add_foreign_key "student_infos", "users"
end
