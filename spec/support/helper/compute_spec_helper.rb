module ComputingSpecHelper
  def json_response
    JSON.parse(response.body)
  end

  def expected_json
    {
      "amount_summary" => {
        "20FT" => {
          "cntr_type"=>"20FT",
          "first_days" => 4,
          "second_days" => 3,
          "third_days" => 5,
          "fourth_days" => 0,
          "first_tariff" => 4500,
          "second_tariff" => 6000,
          "third_tariff" => 9000,
          "fourth_tariff" => 0,
          "volume" => 1
        }
      },
      "calendar_events" => {
        "2024-12-15" => {
          "compute_total_by_the_day" => 0,
          "compute_elements" => {
            "day" => nil,
            "details" => [ { "group" => "freeStart" } ]
          }
        },
        "2024-12-16" => {
          "compute_total_by_the_day" => 0,
          "compute_elements" => {
            "day" => nil,
            "details" => [ { "group" => "freeBetween" } ]
          }
        },
        "2024-12-17" => {
          "compute_total_by_the_day" => 0,
          "compute_elements" => {
            "day" => nil,
            "details" => [ { "group" => "freeFinish" } ]
          }
        },
        "2024-12-18" => {
          "compute_elements" => {
            "day" => 1,
            "details" => [ { "group" => "firstStart", "volume" => 1, "tariff" => 4500, "type" => "20FT DRY", "add_amount" => 4500 } ]
          },
          "compute_total_by_the_day" => 4500
        },
        "2024-12-19" => {
          "compute_elements" => {
            "day" => 2,
            "details" => [ { "group" => "firstBetween", "volume" => 1, "tariff" => 4500, "type" => "20FT DRY", "add_amount" => 4500 } ]
          },
          "compute_total_by_the_day" => 9000
        },
        "2024-12-20" => {
          "compute_elements" => {
            "day" => 3,
            "details" => [ { "group" => "firstBetween", "volume" => 1, "tariff" => 4500, "type" => "20FT DRY", "add_amount" => 4500 } ]
          },
          "compute_total_by_the_day" => 13500
        },
        "2024-12-21" => {
          "compute_elements" => {
            "day" => 4,
            "details" => [ { "group" => "firstFinish", "volume" => 1, "tariff" => 4500, "type" => "20FT DRY", "add_amount" => 4500 } ]
          },
          "compute_total_by_the_day" => 18000
        },
        "2024-12-22" => {
          "compute_elements" => {
            "day" => 5,
            "details" => [ { "group" => "secondStart", "volume" => 1, "tariff" => 6000, "type" => "20FT DRY", "add_amount" => 6000 } ]
          },
          "compute_total_by_the_day" => 24000
        },
        "2024-12-23" => {
          "compute_elements" => {
            "day" => 6,
            "details" => [ { "group" => "secondBetween", "volume" => 1, "tariff" => 6000, "type" => "20FT DRY", "add_amount" => 6000 } ]
          },
          "compute_total_by_the_day" => 30000
        },
        "2024-12-24" => {
          "compute_elements" => {
            "day" => 7,
            "details" => [ { "group" => "secondFinish", "volume" => 1, "tariff" => 6000, "type" => "20FT DRY", "add_amount" => 6000 } ]
          },
          "compute_total_by_the_day" => 36000
        },
        "2024-12-25" => {
          "compute_elements" => {
            "day" => 8,
            "details" => [ { "group" => "thirdStart", "volume" => 1, "tariff" => 9000, "type" => "20FT DRY", "add_amount" => 9000 } ]
          },
          "compute_total_by_the_day" => 45000
        },
        "2024-12-26" => {
          "compute_elements" => {
            "day" => 9,
            "details" => [ { "group" => "thirdBetween", "volume" => 1, "tariff" => 9000, "type" => "20FT DRY", "add_amount" => 9000 } ]
          },
          "compute_total_by_the_day" => 54000
        },
        "2024-12-27" => {
          "compute_elements" => {
            "day" => 10,
            "details" => [ { "group" => "thirdBetween", "volume" => 1, "tariff" => 9000, "type" => "20FT DRY", "add_amount" => 9000 } ]
          },
          "compute_total_by_the_day" => 63000
        },
        "2024-12-28" => {
          "compute_elements" => {
            "day" => 11,
            "details" => [ { "group" => "thirdBetween", "volume" => 1, "tariff" => 9000, "type" => "20FT DRY", "add_amount" => 9000 } ]
          },
          "compute_total_by_the_day" => 72000
        },
        "2024-12-29" => {
          "compute_elements" => {
            "day" => 12,
            "details" => [ { "group" => "thirdBetween", "volume" => 1, "tariff" => 9000, "type" => "20FT DRY", "add_amount" => 9000 } ]
          },
          "compute_total_by_the_day" => 81000
        }
      },
      "start_count" => "着岸日の翌日から / OSA OFF DOCK： 各コンテナの到着日の翌日から",
      "free_day" => 3,
      "service" => "ALL",
      "port" => "ALL",
      "start" => "2024-12-15",
      "finish" => "2024-12-29",
      "calc_method" => "Calendar Day",
      "carrier" => "Carrier 1",
      "total_amount" => 81000,
      "status" => "ok",
      "dem_det" => "dem",
      "message" => "success"
    }
  end
end
