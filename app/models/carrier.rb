class Carrier < ApplicationRecord
  has_many :free_calcs, dependent: :destroy
  scope :active_carriers, lambda {
    where(active_flag: true)
  }
end
