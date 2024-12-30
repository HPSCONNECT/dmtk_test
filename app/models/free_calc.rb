class FreeCalc < ApplicationRecord
  belongs_to :carrier
  has_many :computings, dependent: :destroy

  scope :active_carriers, lambda {
    joins(:carrier)
    .where(carriers: { active_flag: 1 })
    .select(
      "free_calcs.carrier_id AS carrier_id, 
        MAX(carriers.name) AS name, 
        MAX(free_calcs.start_count) AS start_count"
    )
    .group("free_calcs.carrier_id")
  }

  GROUP = {
    "first": 0,
    "second": 1,
    "third": 2,
    "fourth": 3
  }

  TYPE = {
    "20FT DRY" => 1,
    "40FT DRY" => 2,
    "40FT HighCube DRY" => 3,
    "20FT Reefer" => 4,
    "40FT HighCube Reefer" => 5,
    "20FT OpenTop" => 6,
    "40FT OpenTop" => 7,
    "20FT FlatRack" => 8,
    "40FT FlatRack" => 9
  }

  enum container_type: TYPE
  enum calc_method: {calender_day: 0, working_day: 1}
end
