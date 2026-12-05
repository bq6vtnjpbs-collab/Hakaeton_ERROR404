class Criterion < ApplicationRecord

    has_many :documents
    has_many :achievements
    has_many :orders
    validates :activity_area, inclusion: { in: %w[educational research social cultural sports] }
    validates :criterion_number, presence: true
    validates :name, presence: true
    validates :scoring_type, inclusion: { in: %w[individual team] }, allow_nil: true
    validates :points, presence: true, numericality: { greater_than_or_equal_to: 0 }
end