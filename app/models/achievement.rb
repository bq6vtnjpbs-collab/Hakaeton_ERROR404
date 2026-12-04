class Achievement < ApplicationRecord
  belongs_to :User, as: student
  belongs_to :Criterion, foreign_key: :criterion_id
  belongs_to :Source, polymorphic: true
end
