class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class
  DEMO_FLAGS = [['一般',0],['デモ',1]]
  CAERRIER_CODES = {
    0 => "ONE",
    1 => "EverGreen",
    2 => "Cosco",
    3 => "JinJiang",
    4 => "SITC",
    5 => "TSLine",
    6 => "Hapag",
    7 => "CNC",
    8 => "KMTC",
    9 => "YangMing",
    10 => "Maersk",
    11 => "MSC",
    12 => "HMM",
    13 => "Sinokor",
    14 => "WanHai"
  }

  CONTAINER_TYPE = {
    0 => "20F",
    1 => "40F",
    2 => "40F HC",
    3 => "20F Reefer",
    4 => "40F HC Reefer",
    5 => "20F OpenTop",
    6 => "40F OpenTop",
    7 => "20F FlatRack",
    8 => "40F FlatRack"
  }

  CALCULATE = {
    0 => "calender day",
    1 => "working day"
  }
end
