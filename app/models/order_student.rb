class OrderStudent < ApplicationRecord
  belongs_to :order
  belongs_to :user

  # студент не может попасть в один и тот же приказ дважды: один студент + один приказ - одна пара
  validates :user_id, uniqueness: { scope: :order_id }
end