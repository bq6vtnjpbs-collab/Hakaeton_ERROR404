class Campaign < ApplicationRecord
  validates :name, presence: true
  has_many :events
  validates :campaign_type, inclusion: { in: %w[scholarship transfer green_apple summer_vacation] }
end