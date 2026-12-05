class CreateRankingEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :ranking_entries do |t|
      t.references :event, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: { to_table: :users }
      t.integer :total_points
      t.integer :position

      t.timestamps

      t.index [:event_id, :student_id], unique: true
    end
  end
end