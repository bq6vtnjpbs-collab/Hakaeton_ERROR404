class Event < ApplicationRecord
  belongs_to :campaign

  has_many :documents
  has_many :achievements
  has_many :ranking_entries
  
  validates :name, presence: true
  validates :submission_starts_at, presence: true
  validates :submission_ends_at, presence: true
  validates :status, inclusion: { in: %w[accepting closed ranking_completed] }
  validates :upload_window_days, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 14 }, allow_nil: true
end