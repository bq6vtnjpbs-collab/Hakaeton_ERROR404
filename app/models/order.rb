class Order < ApplicationRecord
  belongs_to :criterion

  has_many :order_students
  has_many :users, through: :order_students
  has_many :achievements

  validates :order_number, presence: true
  validates :issued_at, presence: true
end