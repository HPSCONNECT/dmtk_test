class Carrier < ApplicationRecord
  has_many :computings, dependent: :destroy
  has_many :free_calcs, dependent: :destroy
end
