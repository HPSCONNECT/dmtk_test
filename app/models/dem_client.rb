class DemClient < ApplicationRecord
  has_many :dem_contracts, dependent: :destroy
  validates :name, uniqueness: { scope: :company_id }
end
