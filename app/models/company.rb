class Company < ApplicationRecord
  has_many :users, dependent: :destroy
  has_many :purchased_tickets, dependent: :destroy
  has_many :used_tickets, dependent: :destroy
  has_one :enterprise_contract, dependent: :destroy
  validates :name, presence: true
  validates :phone_number, presence: true
  validates :phone_number, format: { with: /\A[0-9]+\z/, message: "数字だけを入力してください" }
  validates :address, presence: true
  accepts_nested_attributes_for :users

  attr_accessor :prefecture
  enum contract_plan: { basic: 0, enterprise: 1, discussing: 2 }, _prefix: true

  def apply_enterprise_plan!
    self.contract_plan = :discussing
    build_enterprise_contract(applied_at: Time.current)
    save!
  end

end
