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

@carrier = Carrier.where(name: "Hapag").first
ngo_free_calcs = @carrier.free_calcs.where(is_dem: true, port: "Nagoya")
other_free_calcs = @carrier.free_calcs.where(is_dem: true, port: "Except Nagoya")

def build_nagoya(free_calc)
  dem_from_dry = [ 1, 5, 10, 22 ]
  dem_to_dry = [ 4, 9, 21, MAX ]
  dem_from_ref = [ 1, 5, 10, 13 ]
  dem_to_ref = [ 4, 9, 12, MAX ]
  dem_from_sp = [ 1, 5, 10, 13 ]
  dem_to_sp = [ 4, 9, 12, MAX ]

  option = { port: "Nagoya", service: "ALL" }
  case free_calc.container_type
  when "20FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 6100, 12000, 20000, 32000 ], [ "first", "second", "third", "fourth" ], option)
  when "40FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 9300, 18000, 30000, 48000 ], [ "first", "second", "third", "fourth" ], option)
  when "40FT HighCube DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 9300, 18000, 30000, 48000 ], [ "first", "second", "third", "fourth" ], option)
  when "20FT Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 11000, 24000, 40000, 72200 ], [ "first", "second", "third", "fourth" ], option)
  when "40FT HighCube Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 16500, 36000, 60000, 108400 ], [ "first", "second", "third", "fourth" ], option)
  when "20FT OpenTop"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 11000, 24000, 40000, 72200 ], [ "first", "second", "third", "fourth" ], option)
  when "40FT OpenTop"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 16500, 36000, 60000, 108400 ], [ "first", "second", "third", "fourth" ], option)
  when "20FT FlatRack"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 11000, 24000, 40000, 72200 ], [ "first", "second", "third", "fourth" ], option)
  when "40FT FlatRack"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 16500, 36000, 60000, 108400 ], [ "first", "second", "third", "fourth" ], option)
  end
end

def build_other_port(free_calc)
  dem_from_dry = [ 1, 5, 10, 22 ]
  dem_to_dry = [ 4, 9, 21, MAX ]
  dem_from_ref = [ 1, 5, 10, 13 ]
  dem_to_ref = [ 4, 9, 12, MAX ]
  dem_from_sp = [ 1, 5, 10, 13 ]
  dem_to_sp = [ 4, 9, 12, MAX ]
  option = { port: "Except Nagoya", service: "ALL" }

  case free_calc.container_type
  when "20FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 5000, 12000, 20000, 32000 ], [ "first", "second", "third", "fourth" ], option)
  when "40FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 7500, 18000, 30000, 48000 ], [ "first", "second", "third", "fourth" ], option)
  when "40FT HighCube DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 7500, 18000, 30000, 48000 ], [ "first", "second", "third", "fourth" ], option)
  when "20FT Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 11000, 24000, 40000, 72200 ], [ "first", "second", "third", "fourth" ], option)
  when "40FT HighCube Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 16500, 36000, 60000, 108400 ], [ "first", "second", "third", "fourth" ], option)
  when "20FT OpenTop"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 11000, 24000, 40000, 72200 ], [ "first", "second", "third", "fourth" ], option)
  when "40FT OpenTop"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 16500, 36000, 60000, 108400 ], [ "first", "second", "third", "fourth" ], option)
  when "20FT FlatRack"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 11000, 24000, 40000, 72200 ], [ "first", "second", "third", "fourth" ], option)
  when "40FT FlatRack"
    BuildComputing.new(free_calc, dem_from_sp, dem_to_sp, [ 16500, 36000, 60000, 108400 ], [ "first", "second", "third", "fourth" ], option)
  end
end

ngo_free_calcs.each do |free_calc|
  build_nagoya(free_calc)
end

other_free_calcs.each do |free_calc|
  build_other_port(free_calc)
end
