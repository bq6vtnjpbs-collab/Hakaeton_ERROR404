class CreateDocuments < ActiveRecord::Migration[8.1]
  def change
    create_table :documents do |t|
      t.references :student_id, null: false, foreign_key: true
      t.references :event_id, null: false, foreign_key: true
      t.references :criterion_id, null: false, foreign_key: true
      t.string :file_hash
      t.string :status
      t.string :ocr_text
      t.string :document_type
      t.string :holder_name
      t.string :organization
      t.datetime :issued_at
      t.string :llm_reasoning
      t.string :llm_raw_response
      t.string :rejection_reason
      t.integer :awarded_points

      t.timestamps
    end
  end
end
