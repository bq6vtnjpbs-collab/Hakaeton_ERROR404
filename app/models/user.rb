class User < ApplicationRecord
    has_secure_password

    has_many :documents, foreign_key: :student_id
    has_many :achievements, foreign_key: :student_id
    has_many :reviews, foreign_key: :validator_id
    has_many :order_students
    has_many :orders, through: :order_students
    has_many :ranking_entries, foreign_key: :student_id

    validates :full_name, presence: true
    validates :login, presence: true, uniqueness: true
    validates :role, inclusion: { in: %w[student validator reviewer organizer] }
end