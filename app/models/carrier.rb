class Carrier < ApplicationRecord
  has_many :computings
  has_many :free_calcs
end
