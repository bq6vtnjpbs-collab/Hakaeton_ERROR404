class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.references :document_id, null: false, foreign_key: true
      t.references :validator_id, null: false, foreign_key: true
      t.string :decision
      t.string :comment

      t.timestamps
    end
  end
end
