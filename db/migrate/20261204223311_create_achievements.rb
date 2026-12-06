class CreateAchievements < ActiveRecord::Migration[8.1]
  def change
    create_table :achievements do |t|
      t.references :student, null: false, foreign_key: { to_table: :users }
      t.references :criterion, null: false, foreign_key: true
      t.references :order, foreign_key: true
      t.references :document, foreign_key: true
      t.integer :points
      t.date :achieved_at

      t.timestamps
    end
  end
end