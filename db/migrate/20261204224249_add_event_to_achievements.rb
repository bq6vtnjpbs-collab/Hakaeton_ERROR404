class AddEventToAchievements < ActiveRecord::Migration[8.1]
  def change
    add_reference :achievements, :event, null: false, foreign_key: true
  end
end
