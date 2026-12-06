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
  validate :submission_dates_are_valid

  private

  def submission_dates_are_valid
    if submission_starts_at.blank? || submission_ends_at.blank?
      return
    end

    if submission_starts_at >= submission_ends_at
      errors.add(:submission_ends_at, "должна быть позже даты начала приёма")
    end
  end
end