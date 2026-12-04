class Event < ApplicationRecord
  belongs_to :campaign, foreign_key: :campaign_id
  has_many :Documents
  has_many :RankingsEntries
end
