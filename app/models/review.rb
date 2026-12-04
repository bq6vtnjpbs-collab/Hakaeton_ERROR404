class Review < ApplicationRecord
  belongs_to :Document, foreign_key: :document_id
  belongs_to :User, as: validator
end
