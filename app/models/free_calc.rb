class FreeCalc < ApplicationRecord
  belongs_to :carrier
  has_many :computings, dependent: :destroy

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

  SHORTEN_TYPE = {
    "20FT" => 1,
    "40FT" => 2,
    "40HC" => 3,
    "20RF" => 4,
    "40RF" => 5,
    "20OT" => 6,
    "40OT" => 7,
    "20FR" => 8,
    "40FR" => 9
  }

  enum container_type: TYPE
  enum calc_method: { calendar_day: 0, working_day: 1, half_working_day: 2, half_working_day_no_sun: 3 }
  # half_working_day: 祝日除
  # half_working_day_no_sun: 日祝除
end
