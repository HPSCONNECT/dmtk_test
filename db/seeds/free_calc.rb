# ====[usage]====
# このモジュールは、DEMの基礎となる以下の値を登録する
#
#  1.フリータイム日数(free_day)
#  2.フルータイム計算方法(calc_method)
#  3.起算日(start_count)
#
# 各船社のWebサイトからFreeTime条件を確認し、更新
#
# calc_methodは以下の通り
# calendar_day: 0
# working_day: 1
# half_working_day: 2
# start_countはyaml参照
#
# CARRIERSはseed.rbを参照している
# ====[usage]====

# ====[start runtime]====

CARRIERS.each_with_index do |carrier, index|
  carrier_id = Carrier.where(name: CARRIERS[index]).first.id
  carrier_name = CARRIERS[index]

  case carrier_name.upcase
  when "ONE"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 1, start_count: 11, container_type: container_type) # DEM dry
    end
    (4..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 1, start_count: 11, container_type: container_type) # DEM not dry
    end
    pp [ carrier_name, carrier_id ]
  when "HMM"
    # Not Nahaサービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 1, start_count: 0, container_type: container_type, port: "Except Naha") # DEM dry
    end

    (4..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 3, calc_method: 1, start_count: 0, container_type: container_type, port: "Except Naha") # DEM OT/FR
    end

    # Nahaサービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 1, start_count: 0, container_type: container_type, port: "Naha") # DEM dry
    end

    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 3, calc_method: 1, start_count: 0, container_type: container_type, port: "Naha") # DEM RF
    end

    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 1, calc_method: 0, start_count: 0, container_type: container_type, port: "Naha") # DEM OT/FR
    end
    pp [ carrier_name, carrier_id ]
  when "HAPAG"
    # NAGOYA
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 5, calc_method: 2, start_count: 2, container_type: container_type, port: "Nagoya") # DEM dry
    end
    (4..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 3, calc_method: 2, start_count: 2, container_type: container_type, port: "Nagoya") # DEM not dry
    end
    # Not NAGOYA
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 5, calc_method: 2, start_count: 2, container_type: container_type, port: "Except Nagoya") # DEM dry
    end
    (4..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 3, calc_method: 2, start_count: 2, container_type: container_type, port: "Except Nagoya") # DEM not dry
    end
    pp [ carrier_name, carrier_id ]
  when "WANHAI"
    # Tokyo Osaka
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 12, container_type: container_type, port: "Tokyo&Osaka") # DEM dry
    end
    (4..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 12, container_type: container_type, port: "Tokyo&Osaka") # DEM not dry
    end
    # Not Tokyo Osaka
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 12, container_type: container_type, port: "Except Tokyo&Osaka") # DEM dry
    end
    (4..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 12, container_type: container_type, port: "Except Tokyo&Osaka") # DEM not dry
    end
    pp [ carrier_name, carrier_id ]
  when "TSLINE"
    # Tokyo Osaka
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 16, container_type: container_type, port: "Tokyo&Osaka") # DEM dry
    end
    (4..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 16, container_type: container_type, port: "Tokyo&Osaka") # DEM not dry
    end
    # Not Tokyo Osaka
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 16, container_type: container_type, port: "Except Tokyo&Osaka") # DEM dry
    end
    (4..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 16, container_type: container_type, port: "Except Tokyo&Osaka") # DEM not dry
    end
    pp [ carrier_name, carrier_id ]
  when "SINOTRANS"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 7, calc_method: 0, start_count: 13, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 0, calc_method: 0, start_count: 13, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 13, container_type: container_type) # DEM OT/FR
    end
    pp [ carrier_name, carrier_id ]
  when "SITC"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 7, calc_method: 0, start_count: 14, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 0, calc_method: 0, start_count: 14, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 14, container_type: container_type) # DEM OT/FR
    end
    pp [ carrier_name, carrier_id ]
  when "YANGMING"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 7, calc_method: 0, start_count: 1, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 1, container_type: container_type) # DEM OT/FR(Ingage)
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 1, container_type: container_type) # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  when "COSCO"
    # Not日中サービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 7, calc_method: 2, start_count: 19, container_type: container_type, service: "Except Japan China Service") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 2, start_count: 19, container_type: container_type, service: "Except Japan China Service") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 2, start_count: 19, container_type: container_type, service: "Except Japan China Service") # DEM OT/FR
    end

    # 日中サービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 8, calc_method: 2, start_count: 19, container_type: container_type, service: "Japan China Service") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 0, calc_method: 2, start_count: 19, container_type: container_type, service: "Japan China Service") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 5, calc_method: 2, start_count: 19, container_type: container_type, service: "Japan China Service") # DEM OT/FR
    end
    pp [ carrier_name, carrier_id ]
  when "JINJIANG"
    # Not Nahaサービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 7, calc_method: 0, start_count: 10, container_type: container_type, port: "Except Naha") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 0, calc_method: 0, start_count: 10, container_type: container_type, port: "Except Naha") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 10, container_type: container_type, port: "Except Naha") # DEM OT/FR
    end

    # Nahaサービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 7, calc_method: 0, start_count: 10, container_type: container_type, port: "Naha") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 0, calc_method: 0, start_count: 10, container_type: container_type, port: "Naha") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 10, container_type: container_type, port: "Naha") # DEM OT/FR
    end
    pp [ carrier_name, carrier_id ]
  when "IAL"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 8, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 8, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 8, container_type: container_type) # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  when "MAERSK"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 8, calc_method: 2, start_count: 7, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 7, calc_method: 2, start_count: 7, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 7, calc_method: 2, start_count: 7, container_type: container_type) # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  when "SINOKOR"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 6, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 6, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 6, container_type: container_type) # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  when "HEUNGA"
    # Not Nahaサービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 6, container_type: container_type, port: "Except Naha") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 6, container_type: container_type, port: "Except Naha") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 6, container_type: container_type, port: "Except Naha") # DEM RF
    end
    # Nahaサービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 6, container_type: container_type, port: "Naha") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 6, container_type: container_type, port: "Naha") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 6, container_type: container_type, port: "Naha") # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  when "KMTC"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 4, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 4, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 4, container_type: container_type) # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  when "NUMSUNG"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 4, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 4, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 4, container_type: container_type) # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  when "PANCON"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 4, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 4, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 4, container_type: container_type) # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  when "CKLINE"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 4, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 4, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 0, calc_method: 0, start_count: 4, container_type: container_type) # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  when "SPGS"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 7, calc_method: 0, start_count: 5, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 5, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 5, container_type: container_type) # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  when "CMACGM"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 7, calc_method: 0, start_count: 3, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 3, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 3, container_type: container_type) # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  when "OOCL"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 6, calc_method: 1, start_count: 18, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 3, calc_method: 1, start_count: 18, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(carrier_id: carrier_id, free_day: 3, calc_method: 1, start_count: 18, container_type: container_type) # DEM RF
    end
    pp [ carrier_name, carrier_id ]
  end
end
