class Criterion < ApplicationRecord
  has_many :Documents
  has_many :Achievements
end
