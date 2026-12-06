class CreateDocuments < ActiveRecord::Migration[8.1]
  def change
    create_table :documents do |t|
      t.references :student, null: false, foreign_key: { to_table: :users }
      t.references :event, null: false, foreign_key: true
      t.references :criterion, foreign_key: true
      t.string :file_hash, index: true
      t.string :status, default: "uploaded"
      t.text :ocr_text
      t.string :document_type
      t.string :holder_name
      t.string :organization
      t.date :issued_at
      t.string :level
      t.string :scoring_type
      t.integer :authors_count
      t.text :llm_reasoning
      t.text :llm_raw_response
      t.string :rejection_reason
      t.integer :awarded_points

      t.timestamps
    end
  end
end