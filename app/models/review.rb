class Review < ApplicationRecord
  belongs_to :document
  belongs_to :validator, class_name: "User"

  validates :decision, inclusion: { in: %w[approved rejected] }
end