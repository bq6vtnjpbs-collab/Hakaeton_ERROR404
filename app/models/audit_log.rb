class AuditLog < ApplicationRecord
  belongs_to :User
  belongs_to :Auditable, polymorphic: true
end
