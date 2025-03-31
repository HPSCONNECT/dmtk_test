require_relative './build_computing'
#
# dem_from [x, y, z]
# x = 最初のタリフ from
# y = 第２期間のタリフ from
# z = 第３期間のタリフ from
#
# dem_from [xx, yy, zz]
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

@carrier = Carrier.where(name: "OOCL").first
free_calcs = @carrier.free_calcs.where(is_dem: true)

def build(free_calc)
  dem_from = [ 1, 5, 10 ]
  dem_to = [ 4, 9, MAX ]

  twenty_d_price = [ 4000, 8000, 16000 ] # 20FT DRY
  fourty_d_price = [ 6000, 12000, 24000 ] # 40FT DRY
  hq_d_price = [ 6000, 12000, 24000 ] # 40FT HighCube DRY
  twenty_r_price = [ 9000, 18000, 36000 ] # 20FT Reefer
  hq_r_price = [ 13500, 27000, 54000 ] # 40FT HighCube Reefer
  twenty_o_price = [ 12000, 18000, 36000 ] # 20FT OpenTop
  hq_o_price = [ 18000, 27000, 54000 ] # 40FT OpenTop
  twenty_f_price = [ 12000, 18000, 36000 ] # 20FT FlatRack
  hq_f_price = [ 18000, 27000, 54000 ] # 40FT FlatRack

  normal_range = [ "first", "second", "third" ]
  long_range = [ "first", "second", "third", "fourth" ]

  case free_calc.container_type
  when "20FT DRY"
    BuildComputing.new(free_calc, dem_from, dem_to, twenty_d_price, twenty_d_price.length == 3 ? normal_range : long_range)
  when "40FT DRY"
    BuildComputing.new(free_calc, dem_from, dem_to, fourty_d_price, fourty_d_price.length == 3 ? normal_range : long_range)
  when "40FT HighCube DRY"
    BuildComputing.new(free_calc, dem_from, dem_to, hq_d_price, hq_d_price.length == 3 ? normal_range : long_range)
  when "20FT Reefer"
    BuildComputing.new(free_calc, dem_from, dem_to, twenty_r_price, twenty_r_price.length == 3 ? normal_range : long_range)
  when "40FT HighCube Reefer"
    BuildComputing.new(free_calc, dem_from, dem_to, hq_r_price, hq_r_price.length == 3 ? normal_range : long_range)
  when "20FT OpenTop"
    BuildComputing.new(free_calc, dem_from, dem_to, twenty_o_price, twenty_o_price.length == 3 ? normal_range : long_range)
  when "40FT OpenTop"
    BuildComputing.new(free_calc, dem_from, dem_to, hq_o_price, hq_o_price.length == 3 ? normal_range : long_range)
  when "20FT FlatRack"
    BuildComputing.new(free_calc, dem_from, dem_to, twenty_f_price, twenty_f_price.length == 3 ? normal_range : long_range)
  when "40FT FlatRack"
    BuildComputing.new(free_calc, dem_from, dem_to, hq_f_price, hq_f_price.length == 3 ? normal_range : long_range)
  end
end

free_calcs.each { |free_calc| build(free_calc) }
