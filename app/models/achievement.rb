class Achievement < ApplicationRecord
  belongs_to :student, class_name: 'User'
  belongs_to :criterion
  belongs_to :event

  # источник у достижения всегда ровно один: либо приказ, либо документ
  belongs_to :order, optional: true
  belongs_to :document, optional: true

  validates :points, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  validate :only_one_source

  private

  def only_one_source
    sources_count = [order_id, document_id].compact.size

    return if sources_count.eql?(1)

    errors.add(:base, 'Achievement must have only one source')
  end
end
