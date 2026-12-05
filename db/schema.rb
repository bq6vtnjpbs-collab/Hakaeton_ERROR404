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

ActiveRecord::Schema[8.1].define(version: 2026_12_04_233221) do
  create_table "achievements", force: :cascade do |t|
    t.integer "student_id", null: false
    t.integer "criterion_id", null: false
    t.integer "order_id"
    t.integer "document_id"
    t.integer "points"
    t.date "achieved_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "event_id", null: false
    t.index ["criterion_id"], name: "index_achievements_on_criterion_id"
    t.index ["document_id"], name: "index_achievements_on_document_id"
    t.index ["event_id"], name: "index_achievements_on_event_id"
    t.index ["order_id"], name: "index_achievements_on_order_id"
    t.index ["student_id"], name: "index_achievements_on_student_id"
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "campaigns", force: :cascade do |t|
    t.string "name"
    t.string "campaign_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "criterions", force: :cascade do |t|
    t.string "activity_area"
    t.string "criterion_number"
    t.string "name"
    t.string "level"
    t.string "scoring_type"
    t.integer "points"
    t.boolean "divide_by_authors", default: false, null: false
    t.text "required_documents"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "documents", force: :cascade do |t|
    t.integer "student_id", null: false
    t.integer "event_id", null: false
    t.integer "criterion_id"
    t.string "file_hash"
    t.string "status", default: "uploaded"
    t.text "ocr_text"
    t.string "document_type"
    t.string "holder_name"
    t.string "organization"
    t.date "issued_at"
    t.string "level"
    t.string "scoring_type"
    t.integer "authors_count"
    t.text "llm_reasoning"
    t.text "llm_raw_response"
    t.string "rejection_reason"
    t.integer "awarded_points"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["criterion_id"], name: "index_documents_on_criterion_id"
    t.index ["event_id"], name: "index_documents_on_event_id"
    t.index ["file_hash"], name: "index_documents_on_file_hash"
    t.index ["student_id"], name: "index_documents_on_student_id"
  end

  create_table "events", force: :cascade do |t|
    t.integer "campaign_id", null: false
    t.string "name"
    t.datetime "submission_starts_at"
    t.datetime "submission_ends_at"
    t.integer "upload_window_days"
    t.string "status", default: "accepting"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["campaign_id"], name: "index_events_on_campaign_id"
  end

  create_table "order_students", force: :cascade do |t|
    t.integer "order_id", null: false
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id", "user_id"], name: "index_order_students_on_order_id_and_user_id", unique: true
    t.index ["order_id"], name: "index_order_students_on_order_id"
    t.index ["user_id"], name: "index_order_students_on_user_id"
  end

  create_table "orders", force: :cascade do |t|
    t.string "order_number"
    t.date "issued_at"
    t.integer "criterion_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["criterion_id"], name: "index_orders_on_criterion_id"
  end

  create_table "ranking_entries", force: :cascade do |t|
    t.integer "event_id", null: false
    t.integer "student_id", null: false
    t.integer "total_points"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id", "student_id"], name: "index_ranking_entries_on_event_id_and_student_id", unique: true
    t.index ["event_id"], name: "index_ranking_entries_on_event_id"
    t.index ["student_id"], name: "index_ranking_entries_on_student_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.integer "document_id", null: false
    t.integer "validator_id", null: false
    t.string "decision"
    t.string "comment"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["document_id"], name: "index_reviews_on_document_id"
    t.index ["validator_id"], name: "index_reviews_on_validator_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "full_name"
    t.string "login"
    t.string "password_digest"
    t.string "role"
    t.string "group_name"
    t.string "institute"
    t.string "study_direction"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["login"], name: "index_users_on_login", unique: true
  end

  add_foreign_key "achievements", "criterions"
  add_foreign_key "achievements", "documents"
  add_foreign_key "achievements", "events"
  add_foreign_key "achievements", "orders"
  add_foreign_key "achievements", "users", column: "student_id"
  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "documents", "criterions"
  add_foreign_key "documents", "events"
  add_foreign_key "documents", "users", column: "student_id"
  add_foreign_key "events", "campaigns"
  add_foreign_key "order_students", "orders"
  add_foreign_key "order_students", "users"
  add_foreign_key "orders", "criterions"
  add_foreign_key "ranking_entries", "events"
  add_foreign_key "ranking_entries", "users", column: "student_id"
  add_foreign_key "reviews", "documents"
  add_foreign_key "reviews", "users", column: "validator_id"
end
