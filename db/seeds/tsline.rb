require_relative './build_computing'
# 超過期間を配列に入力する。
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

@carrier = Carrier.where(name: "TSLine").first
tyo_osa_free_calcs = @carrier.free_calcs.where(is_dem: true, port: "Tokyo&Osaka")
other_free_calcs = @carrier.free_calcs.where(is_dem: true, port: "Except Tokyo&Osaka")

def build_tokyo_osaka(free_calc)
  dem_from_dry = [ 1, 4, 7 ]
  dem_to_dry = [ 3, 6, MAX ]
  dem_from_ref = [ 1, 4, 7 ]
  dem_to_ref = [ 3, 6, MAX ]
  dem_from_sp = [ 1, 4, 7 ]
  dem_to_sp = [ 3, 6, MAX ]
  option = { port: "Tokyo&Osaka", service: "ALL" }
  case free_calc.container_type
  when "20FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 8000, 14000, 22000 ], [ "first", "second", "third" ], option)
  when "40FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 16000, 28000, 44000 ], [ "first", "second", "third" ], option)
  when "40FT HighCube DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 16000, 28000, 44000 ], [ "first", "second", "third" ], option)
  when "20FT Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 12700, 24700, 36700 ], [ "first", "second", "third" ], option)
  when "40FT HighCube Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 25400, 37400, 49400 ], [ "first", "second", "third" ], option)
  when "20FT OpenTop"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 12700, 24700, 36700 ], [ "first", "second", "third" ], option)
  when "40FT OpenTop"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 25400, 37400, 49400 ], [ "first", "second", "third" ], option)
  when "20FT FlatRack"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 12700, 24700, 36700 ], [ "first", "second", "third" ], option)
  when "40FT FlatRack"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 25400, 37400, 49400 ], [ "first", "second", "third" ], option)
  end
end

def build_other_port(free_calc)
  dem_from_dry = [ 1, 4, 7 ]
  dem_to_dry = [ 3, 6, MAX ]
  dem_from_ref = [ 1, 4, 7 ]
  dem_to_ref = [ 3, 6, MAX ]
  dem_from_sp = [ 1, 4, 7 ]
  dem_to_sp = [ 3, 6, MAX ]
  option = { port: "Except Tokyo&Osaka", service: "all" }

  case free_calc.container_type
  when "20FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 6000, 12000, 18000 ], [ "first", "second", "third" ], option)
  when "40FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 13000, 25000, 40000 ], [ "first", "second", "third" ], option)
  when "40FT HighCube DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 13000, 25000, 40000 ], [ "first", "second", "third" ], option)
  when "20FT Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 12000, 24000, 36000 ], [ "first", "second", "third" ], option)
  when "40FT HighCube Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 24000, 36000, 48000 ], [ "first", "second", "third" ], option)
  when "20FT OpenTop"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 12000, 24000, 36000 ], [ "first", "second", "third" ], option)
  when "40FT OpenTop"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 24000, 36000, 48000 ], [ "first", "second", "third" ], option)
  when "20FT FlatRack"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 12000, 24000, 36000 ], [ "first", "second", "third" ], option)
  when "40FT FlatRack"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 24000, 36000, 48000 ], [ "first", "second", "third" ], option)
  end
end

tyo_osa_free_calcs.each do |free_calc|
  build_tokyo_osaka(free_calc)
end

other_free_calcs.each do |free_calc|
  build_other_port(free_calc)
end
