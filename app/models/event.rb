class Event < ApplicationRecord
  STATUSES = %w[accepting closed ranking_completed].freeze

  belongs_to :campaign

  has_many :documents, dependent: :destroy
  has_many :achievements, dependent: :destroy
  has_many :ranking_entries, dependent: :destroy

  validates :name, presence: true
  validates :submission_starts_at, presence: true
  validates :submission_ends_at, presence: true
  validates :status, inclusion: { in: STATUSES }
  validates :upload_window_days, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 14 },
                                 allow_nil: true
  validate :submission_ends_after_start

  private

  def submission_ends_after_start
    return if submission_starts_at.blank? || submission_ends_at.blank?

    return unless submission_ends_at <= submission_starts_at

    errors.add(:submission_ends_at, 'must be after submission start date')
  end
end
