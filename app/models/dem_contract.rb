class DemContract < ApplicationRecord
  belongs_to :dem_client
  has_many :dem_conditions, dependent: :destroy
  accepts_nested_attributes_for :dem_conditions, allow_destroy: true
end
