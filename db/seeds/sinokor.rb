require_relative './build_computing'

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

@carrier = Carrier.where(name: "Sinokor").first
free_calcs = @carrier.free_calcs.where(is_dem: true)

def build(free_calc)
  dem_from_dry = [ 1, 7 ]
  dem_to_dry = [ 6, MAX ]
  dem_from_ref = [ 1, 7 ]
  dem_to_ref = [ 6, MAX ]
  dem_from_sp = [ 1, 7 ]
  dem_to_sp = [ 6, MAX ]

  twenty_d_price = [ 4000, 8000 ]
  fourty_d_price = [ 6000, 12000 ] # 40FT DRY
  hq_d_price = [ 6000, 12000 ] # 40FT HighCube DRY
  twenty_r_price = [ 9000, 18000 ] # 20FT Reefer
  hq_r_price = [ 13500, 27000 ] # 40FT HighCube Reefer
  twenty_o_price = [ 9000, 18000 ] # 20FT OpenTop
  hq_o_price = [ 13500, 27000 ] # 40FT OpenTop
  twenty_f_price = [ 9000, 18000 ] # 20FT FlatRack
  hq_f_price = [ 13500, 27000 ] # 40FT FlatRack

  range = [ "first", "second" ]

  case free_calc.container_type
  when "20FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, twenty_d_price, range)
  when "40FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, fourty_d_price, range)
  when "40FT HighCube DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, hq_d_price, range)
  when "20FT Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_from_ref, twenty_r_price, range)
  when "40FT HighCube Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, hq_r_price, range)
  when "20FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, twenty_o_price, range)
  when "40FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, hq_o_price,  range)
  when "20FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, twenty_f_price, range)
  when "40FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, hq_f_price, range)
  end
end

free_calcs.each { |free_calc| build(free_calc) }
