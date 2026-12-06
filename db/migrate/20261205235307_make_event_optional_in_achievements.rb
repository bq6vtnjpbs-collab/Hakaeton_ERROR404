class MakeEventOptionalInAchievements < ActiveRecord::Migration[8.1]
  def change
    change_column_null :achievements, :event_id, true
  end
end
