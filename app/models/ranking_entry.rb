class RankingEntry < ApplicationRecord
  belongs_to :event
  belongs_to :student, class_name: "User"

  validates :student_id, uniqueness: { scope: :event_id }
  validates :total_points, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :position, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true
end