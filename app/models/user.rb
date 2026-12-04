class User < ApplicationRecord
  has_many :Documents
  has_many :Achievements
  has_many :RankingsEntries
  has_many :Reviews
  has_many :OrdersStudents
  has_many :Orders, through: :OrdersStudents
  has_many :AuditLogs
end
