class Achievement < ApplicationRecord
  belongs_to :student, class_name: "User"
  belongs_to :criterion
  belongs_to :event

  # источник у достижения всегда ровно один: либо приказ, либо документ
  belongs_to :order, optional: true
  belongs_to :document, optional: true

  validates :points, presence: true, numericality: { greater_than_or_equal_to: 0 }
end