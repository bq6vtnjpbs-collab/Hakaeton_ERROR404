class CreateRankingEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :ranking_entries do |t|
      t.references :event_id, null: false, foreign_key: true
      t.references :student_id, null: false, foreign_key: true
      t.integer :total_points
      t.integer :position

      t.timestamps
    end
  end
end
