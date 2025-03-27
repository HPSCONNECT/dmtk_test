require_relative './build_det_computing'
#
# dem_from_dry [x, y, z]
# x = 最初のタリフ from
# y = 第２期間のタリフ from
# z = 第３期間のタリフ from
#
# dem_from_dry [xx, yy, zz]
# xx = 最初のタリフ to
# yy = 最初のタリフ to
# zz = 最初のタリフ to
#
# newの第４引数
# [最初のタリフ, 第２期間のタリフ、第３期間のタリフ、最後の期間のタリフ]
#
# newの第５引数
# 第１から第４まで。
# ["first", "second", "third"]

@carrier = Carrier.where(name: "Cosco").first
other_free_calcs = @carrier.free_calcs.where(is_dem: false, service: "Except Japan China Service")
jp_cn_free_calcs = @carrier.free_calcs.where(is_dem: false, service: "Japan China Service")

def set_range(tariff)
  case tariff.length
  when 2
    [ "first", "second" ]
  when 3
    [ "first", "second", "third" ]
  when 4
    [ "first", "second", "third", "fourth" ]
  when 5
    [ "first", "second", "third", "fourth", "fifth" ]
  end
end

def build_japan_china(free_calc)
  dem_from_dry = [ 1, 6 ]
  dem_to_dry = [ 5, MAX ]
  dem_from_ref = [ 1, 6 ]
  dem_to_ref = [ 5, MAX ]
  dem_from_sp = [ 1, 6 ]
  dem_to_sp = [ 5, MAX ]

  twenty_d_price = [ 600, 1200 ]
  fourty_d_price = [ 1200, 2400 ] # 40FT DRY
  hq_d_price = [ 1200, 2400 ] # 40FT HighCube DRY
  twenty_r_price = [ 3500, 10500 ] # 20FT Reefer
  hq_r_price = [ 7000, 21000 ] # 40FT HighCube Reefer
  twenty_o_price = [ 3500, 10500 ] # 20FT OpenTop
  hq_o_price = [ 7000, 21000 ] # 40FT OpenTop
  twenty_f_price = [ 3500, 10500 ] # 20FT FlatRack
  hq_f_price = [ 7000, 21000 ] # 40FT FlatRack

  case free_calc.container_type
  when "20FT DRY"
    BuildDetComputing.new(free_calc, dem_from_dry, dem_to_dry, twenty_d_price, set_range(twenty_d_price), { port: "ALL", service: "Japan China Service" })
  when "40FT DRY"
    BuildDetComputing.new(free_calc, dem_from_dry, dem_to_dry, fourty_d_price, set_range(fourty_d_price), { port: "ALL", service: "Japan China Service" })
  when "40FT HighCube DRY"
    BuildDetComputing.new(free_calc, dem_from_dry, dem_to_dry, hq_d_price, set_range(hq_d_price), { port: "ALL", service: "Japan China Service" })
  when "20FT Reefer"
    BuildDetComputing.new(free_calc, dem_from_ref, dem_to_ref, twenty_r_price, set_range(twenty_r_price), { port: "ALL", service: "Japan China Service" })
  when "40FT HighCube Reefer"
    BuildDetComputing.new(free_calc, dem_from_ref, dem_to_ref, hq_r_price, set_range(hq_r_price), { port: "ALL", service: "Japan China Service" })
  when "20FT OpenTop"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, twenty_o_price, set_range(twenty_o_price), { port: "ALL", service: "Japan China Service" })
  when "40FT OpenTop"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, hq_o_price, set_range(hq_o_price), { port: "ALL", service: "Japan China Service" })
  when "20FT FlatRack"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, twenty_f_price, set_range(twenty_f_price), { port: "ALL", service: "Japan China Service" })
  when "40FT FlatRack"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, hq_f_price, set_range(hq_f_price), { port: "ALL", service: "Japan China Service" })
  end
end

def build_other(free_calc)
  dem_from_dry = [ 1, 6, 14 ]
  dem_to_dry = [ 5, 13, MAX ]
  dem_from_ref = [ 1, 6 ]
  dem_to_ref = [ 5, MAX ]
  dem_from_sp = [ 1, 6 ]
  dem_to_sp = [ 5, MAX ]

  twenty_d_price = [ 1200, 2400, 2600 ]
  fourty_d_price = [ 1800, 3600, 3900 ] # 40FT DRY
  hq_d_price = [ 1950, 3900, 4200 ] # 40FT HighCube DRY
  twenty_r_price = [ 5500, 8000 ] # 20FT Reefer
  hq_r_price = [ 8000, 12000 ] # 40FT HighCube Reefer
  twenty_o_price = [ 5500, 8000 ] # 20FT OpenTop
  hq_o_price = [ 8000, 12000 ] # 40FT OpenTop
  twenty_f_price = [ 5500, 8000 ] # 20FT FlatRack
  hq_f_price = [ 8000, 12000 ] # 40FT FlatRack

  case free_calc.container_type
  when "20FT DRY"
    BuildDetComputing.new(free_calc, dem_from_dry, dem_to_dry, twenty_d_price, set_range(twenty_d_price), { port: "ALL", service: "Except Japan China Service" })
  when "40FT DRY"
    BuildDetComputing.new(free_calc, dem_from_dry, dem_to_dry, fourty_d_price, set_range(fourty_d_price), { port: "ALL", service: "Except Japan China Service" })
  when "40FT HighCube DRY"
    BuildDetComputing.new(free_calc, dem_from_dry, dem_to_dry, hq_d_price, set_range(hq_d_price), { port: "ALL", service: "Except Japan China Service" })
  when "20FT Reefer"
    BuildDetComputing.new(free_calc, dem_from_ref, dem_to_ref, twenty_r_price, set_range(twenty_r_price), { port: "ALL", service: "Except Japan China Service" })
  when "40FT HighCube Reefer"
    BuildDetComputing.new(free_calc, dem_from_ref, dem_to_ref, hq_r_price, set_range(hq_r_price), { port: "ALL", service: "Except Japan China Service" })
  when "20FT OpenTop"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, twenty_o_price, set_range(twenty_o_price), { port: "ALL", service: "Except Japan China Service" })
  when "40FT OpenTop"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, hq_o_price, set_range(hq_o_price), { port: "ALL", service: "Except Japan China Service" })
  when "20FT FlatRack"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, twenty_f_price, set_range(twenty_f_price), { port: "ALL", service: "Except Japan China Service" })
  when "40FT FlatRack"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, hq_f_price, set_range(hq_f_price), { port: "ALL", service: "Except Japan China Service" })
  end
end

other_free_calcs.each do |free_calc|
  build_other(free_calc)
end

jp_cn_free_calcs.each do |free_calc|
  build_japan_china(free_calc)
end
