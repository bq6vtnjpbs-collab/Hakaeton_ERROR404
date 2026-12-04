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

ActiveRecord::Schema[8.1].define(version: 2026_12_04_190715) do
  create_table "achievements", force: :cascade do |t|
    t.integer "student_id_id", null: false
    t.integer "criterion_id_id", null: false
    t.integer "points"
    t.string "source_type"
    t.integer "source_id_id", null: false
    t.datetime "achieved_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["criterion_id_id"], name: "index_achievements_on_criterion_id_id"
    t.index ["source_id_id"], name: "index_achievements_on_source_id_id"
    t.index ["student_id_id"], name: "index_achievements_on_student_id_id"
  end

  create_table "audit_logs", force: :cascade do |t|
    t.integer "user_id_id", null: false
    t.string "action"
    t.string "auditable_type"
    t.integer "auditable_id_id", null: false
    t.string "details"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["auditable_id_id"], name: "index_audit_logs_on_auditable_id_id"
    t.index ["user_id_id"], name: "index_audit_logs_on_user_id_id"
  end

  create_table "campaigns", force: :cascade do |t|
    t.string "name"
    t.string "campaign_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "criterions", force: :cascade do |t|
    t.string "activity_area"
    t.text "criterion_number"
    t.string "name"
    t.integer "level"
    t.string "scoring_type"
    t.integer "points"
    t.boolean "divide_by_authors"
    t.integer "required_documents_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["required_documents_id"], name: "index_criterions_on_required_documents_id"
  end

  create_table "documents", force: :cascade do |t|
    t.integer "student_id_id", null: false
    t.integer "event_id_id", null: false
    t.integer "criterion_id_id", null: false
    t.string "file_hash"
    t.string "status"
    t.string "ocr_text"
    t.string "document_type"
    t.string "holder_name"
    t.string "organization"
    t.datetime "issued_at"
    t.string "llm_reasoning"
    t.string "llm_raw_response"
    t.string "rejection_reason"
    t.integer "awarded_points"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["criterion_id_id"], name: "index_documents_on_criterion_id_id"
    t.index ["event_id_id"], name: "index_documents_on_event_id_id"
    t.index ["student_id_id"], name: "index_documents_on_student_id_id"
  end

  create_table "events", force: :cascade do |t|
    t.integer "campaign_id_id", null: false
    t.string "name"
    t.datetime "submission_starts_at"
    t.datetime "submission_ends_at"
    t.integer "upload_window_days"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["campaign_id_id"], name: "index_events_on_campaign_id_id"
  end

  create_table "order_students", force: :cascade do |t|
    t.integer "order_id_id", null: false
    t.integer "user_id_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id_id"], name: "index_order_students_on_order_id_id"
    t.index ["user_id_id"], name: "index_order_students_on_user_id_id"
  end

  create_table "orders", force: :cascade do |t|
    t.text "order_number"
    t.datetime "issued_at"
    t.integer "gratitude_level"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "ranking_entries", force: :cascade do |t|
    t.integer "event_id_id", null: false
    t.integer "student_id_id", null: false
    t.integer "total_points"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id_id"], name: "index_ranking_entries_on_event_id_id"
    t.index ["student_id_id"], name: "index_ranking_entries_on_student_id_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.integer "document_id_id", null: false
    t.integer "validator_id_id", null: false
    t.string "decision"
    t.string "comment"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["document_id_id"], name: "index_reviews_on_document_id_id"
    t.index ["validator_id_id"], name: "index_reviews_on_validator_id_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "full_name"
    t.string "login"
    t.string "email"
    t.string "password_digest"
    t.string "role"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "achievements", "criterion_ids"
  add_foreign_key "achievements", "source_ids"
  add_foreign_key "achievements", "student_ids"
  add_foreign_key "audit_logs", "auditable_ids"
  add_foreign_key "audit_logs", "user_ids"
  add_foreign_key "criterions", "required_documents", column: "required_documents_id"
  add_foreign_key "documents", "criterion_ids"
  add_foreign_key "documents", "event_ids"
  add_foreign_key "documents", "student_ids"
  add_foreign_key "events", "campaign_ids"
  add_foreign_key "order_students", "order_ids"
  add_foreign_key "order_students", "user_ids"
  add_foreign_key "ranking_entries", "event_ids"
  add_foreign_key "ranking_entries", "student_ids"
  add_foreign_key "reviews", "document_ids"
  add_foreign_key "reviews", "validator_ids"
end
