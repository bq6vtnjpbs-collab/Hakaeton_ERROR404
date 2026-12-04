class Order < ApplicationRecord
  has_many :OrdersStudents
  has_many :Users, through: :OrdersStudents
end
