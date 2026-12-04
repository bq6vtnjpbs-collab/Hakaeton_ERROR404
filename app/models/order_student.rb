class OrderStudent < ApplicationRecord
  belongs_to :Order, foreign_key: :order_id
  belongs_to :User, foreign_key: :user_id
end
