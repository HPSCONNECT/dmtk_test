class Company < ApplicationRecord
  has_many :users, dependent: :destroy
  enum :level, { suspended: 0, good: 1 }
  enum :function, { general: 0 }
  DEMO_FLAGS = [['一般',0],['デモ',1]]
  validates :company_code, uniqueness: true
end
