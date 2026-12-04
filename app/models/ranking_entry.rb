class RankingEntry < ApplicationRecord
  belongs_to :Event, foreign_key: :event_id
  belongs_to :User, as: student
end
