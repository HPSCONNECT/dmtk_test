class Company < ApplicationRecord
  has_many :users, dependent: :destroy
  validates :name, presence: true
  accepts_nested_attributes_for :users

  attr_accessor :prefecture
  enum :contract_plan, { basic: 0, enterprise: 1 }
end
