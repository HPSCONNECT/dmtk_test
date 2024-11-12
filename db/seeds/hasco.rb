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

@carrier = Carrier.where(name: "Hasco").first
free_calcs = @carrier.free_calcs

def build(free_calc)
  dem_from_dry = [1, 5, 10]
  dem_to_dry = [4, 9, MAX]
  dem_from_ref = [1, 5, 9, 14]
  dem_to_ref = [4, 8, 13, MAX]

  case free_calc.container_type
  when "20FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [3000, 6000, 12000], ["first", "second", "third"])
  when "40FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [4500, 9000, 18000], ["first", "second", "third"])
  when "40FT HighCube DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [4500, 9000, 18000], ["first", "second", "third"])
  when "20FT Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_from_ref, [5000, 9000, 18000, 36000], ["first", "second", "third", "fourth"])
  when "40FT HighCube Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [5000, 13500, 27000, 54000], ["first", "second", "third", "fourth"])
  when "20FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [9000, 18000, 36000], ["first", "second", "third"])
  when "40FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [13500, 27000, 54000], ["first", "second", "third"])
  when "20FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [9000, 18000, 36000], ["first", "second", "third"])
  when "40FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [13500, 27000, 54000], ["first", "second", "third"])
  end
  pp "#{free_calc.container_type}生成"
end

free_calcs.each { |free_calc| build(free_calc) }
