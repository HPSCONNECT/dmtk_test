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

@carrier = Carrier.where(name: "CMACGM").first
free_calcs = @carrier.free_calcs.where(is_dem: false)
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

def build(free_calc)
  dem_from_ref = [ 1, 7, 13, 42 ]
  dem_to_ref = [ 6, 12, 41, MAX ]
  dem_from_sp = [ 1, 7, 13, 42 ]
  dem_to_sp = [ 6, 12, 41, MAX ]

  dem_from_20f = [ 1, 5, 40 ]
  dem_to_20f = [ 4, 39, MAX ]
  dem_from_40f = [ 1, 5, 25, 40 ]
  dem_to_40f = [ 4, 24, 39, MAX ]

  twenty_d_price = [ 3600, 7100, 13100 ]
  fourty_d_price = [ 5200, 10200, 30600, 91800 ] # 40FT DRY
  hq_d_price = [ 5200, 10200, 30600, 91800 ] # 40FT HighCube DRY
  twenty_r_price = [ 6500, 11500, 14800, 29700 ] # 20FT Reefer
  hq_r_price = [ 10200, 16000, 21200, 42400 ] # 40FT HighCube Reefer
  twenty_o_price = [ 6500, 11500, 14800, 29700 ] # 20FT OpenTop
  hq_o_price = [ 10200, 16000, 21200, 42400 ] # 40FT OpenTop
  twenty_f_price = [ 6500, 11500, 14800, 29700 ] # 20FT FlatRack
  hq_f_price = [ 10200, 16000, 21200, 42400 ] # 40FT FlatRack

  case free_calc.container_type
  when "20FT DRY"
    BuildDetComputing.new(free_calc, dem_from_20f, dem_to_20f, twenty_d_price, set_range(twenty_d_price))
  when "40FT DRY"
    BuildDetComputing.new(free_calc, dem_from_40f, dem_to_40f, fourty_d_price, set_range(fourty_d_price))
  when "40FT HighCube DRY"
    BuildDetComputing.new(free_calc, dem_from_40f, dem_to_40f, hq_d_price, set_range(hq_d_price))
  when "20FT Reefer"
    BuildDetComputing.new(free_calc, dem_from_ref, dem_to_ref, twenty_r_price, set_range(twenty_r_price))
  when "40FT HighCube Reefer"
    BuildDetComputing.new(free_calc, dem_from_ref, dem_to_ref, hq_r_price, set_range(hq_r_price))
  when "20FT OpenTop"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, twenty_o_price, set_range(twenty_o_price))
  when "40FT OpenTop"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, hq_o_price, set_range(hq_o_price))
  when "20FT FlatRack"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, twenty_f_price, set_range(twenty_f_price))
  when "40FT FlatRack"
    BuildDetComputing.new(free_calc, dem_from_sp, dem_to_sp, hq_f_price, set_range(hq_f_price))
  end
end

free_calcs.each { |free_calc| build(free_calc) }
