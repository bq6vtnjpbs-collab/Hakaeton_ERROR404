class Campaign < ApplicationRecord
  has_many :events, dependent: :destroy

  validates :name, presence: true
  validates :campaign_type, inclusion: { in: %w[scholarship transfer green_apple summer_vacation] }
end
