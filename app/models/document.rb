class Document < ApplicationRecord
  belongs_to :User, as: student
  belongs_to :Event, foreign_key: :event_id
  belongs_to :Criterion, foreign_key: :criterion_id
  has_many :Reviews
  has_one :Achievement
  has_one_attached :File
end
