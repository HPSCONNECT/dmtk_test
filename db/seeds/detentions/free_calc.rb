CARRIERS.each_with_index do |carrier, index|
  carrier_id = Carrier.where(name: CARRIERS[index]).first.id
  carrier_name = CARRIERS[index]

  case carrier_name.upcase
  when "ONE"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 1, start_count: 99, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 1, start_count: 99, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 1, start_count: 99, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "HMM"
    # Not Nahaサービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 98, container_type: container_type, port: "Except Naha") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 98, container_type: container_type, port: "Except Naha") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 98, container_type: container_type, port: "Except Naha") # DEM OT/FR
    end

    # Nahaサービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 3, start_count: 98, container_type: container_type, port: "Naha") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 3, start_count: 98, container_type: container_type, port: "Naha") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 3, start_count: 98, container_type: container_type, port: "Naha") # DEM OT/FR
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "HAPAG"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 2, start_count: 98, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 2, start_count: 98, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 2, start_count: 98, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "WANHAI"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "TSLINE"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type, port: "Except Tokyo&Osaka") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type, port: "Except Tokyo&Osaka") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type, port: "Except Tokyo&Osaka") # DEM RF
    end

    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type, port: "Tokyo&Osaka") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type, port: "Tokyo&Osaka") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type, port: "Tokyo&Osaka") # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "SINOTRANS"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 99, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "SITC"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 97, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 97, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 97, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "YANGMING"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 99, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "COSCO"
    # Not日中サービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 99, container_type: container_type, service: "Except Japan China Service") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 99, container_type: container_type, service: "Except Japan China Service") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 99, container_type: container_type, service: "Except Japan China Service") # DEM OT/FR
    end

    # 日中サービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 99, container_type: container_type, service: "Japan China Service") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 99, container_type: container_type, service: "Japan China Service") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 99, container_type: container_type, service: "Japan China Service") # DEM OT/FR
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "JINJIANG"
    # Not Nahaサービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 99, container_type: container_type, port: "Except Naha") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 99, container_type: container_type, port: "Except Naha") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 99, container_type: container_type, port: "Except Naha") # DEM OT/FR
    end

    # Nahaサービス
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 99, container_type: container_type, port: "Naha") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 99, container_type: container_type, port: "Naha") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 99, container_type: container_type, port: "Naha") # DEM OT/FR
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "OOCL"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 1, start_count: 99, container_type: container_type, service: "Trans Pacific Service") # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 1, start_count: 99, container_type: container_type, service: "Trans Pacific Service") # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 1, start_count: 99, container_type: container_type, service: "Trans Pacific Service") # DEM OT/FR
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "IAL"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "MAERSK"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 2, start_count: 98, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 2, start_count: 98, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 2, start_count: 98, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "SINOKOR"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 98, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 98, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 98, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "HEUNGA"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 98, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 98, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 98, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "KMTC"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 98, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 98, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 98, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "NUMSUNG"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 98, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 98, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 98, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "PANCON"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 99, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "CKLINE"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 99, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 2, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "SPGS"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 5, calc_method: 0, start_count: 98, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 98, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 3, calc_method: 0, start_count: 98, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  when "CMACGM"
    [ 1, 2, 3 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 6, calc_method: 0, start_count: 99, container_type: container_type) # DEM dry
    end
    [ 4, 5 ].each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    (6..9).to_a.each do |container_type|
      FreeCalc.create!(is_dem: false, carrier_id: carrier_id, free_day: 4, calc_method: 0, start_count: 99, container_type: container_type) # DEM RF
    end
    pp [ "DET", carrier_name, carrier_id ]
  end
end
