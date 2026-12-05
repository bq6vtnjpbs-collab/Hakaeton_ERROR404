class Document < ApplicationRecord
  belongs_to :student, class_name: "User"
  belongs_to :event
  belongs_to :criterion, optional: true

  # файл документа через Active Storage (PDF, картинка, скан)
  has_one_attached :file

  has_one :achievement
  has_many :reviews

  validates :status, inclusion: { in: %w[uploaded processing pending_review approved rejected] }
  validates :level, inclusion: { in: %w[international all_russian regional city university] }, allow_nil: true
  validates :scoring_type, inclusion: { in: %w[individual team] }, allow_nil: true
end