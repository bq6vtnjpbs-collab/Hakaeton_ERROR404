class CreateAchievements < ActiveRecord::Migration[8.1]
  def change
    create_table :achievements do |t|
      t.references :student_id, null: false, foreign_key: true
      t.references :criterion_id, null: false, foreign_key: true
      t.integer :points
      t.string :source_type
      t.references :source_id, null: false, foreign_key: true
      t.datetime :achieved_at

      t.timestamps
    end
  end
end
