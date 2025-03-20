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

@carrier = Carrier.where(name: "WanHai").first
tyo_osa_free_calcs = @carrier.free_calcs.where(is_dem: true, port: "Tokyo&Osaka")
other_free_calcs = @carrier.free_calcs.where(is_dem: true, port: "Except Tokyo&Osaka")

def build_tokyo_osaka(free_calc)
  dem_from_dry = [ 1, 4, 7 ]
  dem_to_dry = [ 3, 6, MAX ]
  dem_from_ref = [ 1, 4, 7 ]
  dem_to_ref = [ 3, 6, MAX ]

  option = { port: "Tokyo&Osaka", service: "all" }
  case free_calc.container_type
  when "20FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 9500, 15000, 24500 ], [ "first", "second", "third" ], option)
  when "40FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 19000, 29500, 49000 ], [ "first", "second", "third" ], option)
  when "40FT HighCube DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 19000, 29500, 49000 ], [ "first", "second", "third" ], option)
  when "20FT Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 13000, 24500, 36500 ], [ "first", "second", "third" ], option)
  when "40FT HighCube Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 26000, 37000, 49000 ], [ "first", "second", "third" ], option)
  when "20FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 13000, 24500, 36500 ], [ "first", "second", "third" ], option)
  when "40FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 26000, 37000, 49000 ], [ "first", "second", "third" ], option)
  when "20FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 13000, 24500, 36500 ], [ "first", "second", "third" ], option)
  when "40FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 26000, 37000, 49000 ], [ "first", "second", "third" ], option)
  end
end

def build_other_port(free_calc)
  dem_from_dry = [ 1, 4, 7 ]
  dem_to_dry = [ 3, 6, MAX ]
  dem_from_ref = [ 1, 4, 7 ]
  dem_to_ref = [ 3, 6, MAX ]
  option = { port: "Except Tokyo&Osaka", service: "all" }

  case free_calc.container_type
  when "20FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 9000, 14500, 22500 ], [ "first", "second", "third" ], option)
  when "40FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 18000, 28500, 45000 ], [ "first", "second", "third" ], option)
  when "40FT HighCube DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 18000, 28500, 45000 ], [ "first", "second", "third" ], option)
  when "20FT Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 13000, 24500, 36500 ], [ "first", "second", "third" ], option)
  when "40FT HighCube Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, [ 26000, 37000, 49000 ], [ "first", "second", "third" ], option)
  when "20FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 13000, 24500, 36500 ], [ "first", "second", "third" ], option)
  when "40FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 26000, 37000, 49000 ], [ "first", "second", "third" ], option)
  when "20FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 13000, 24500, 36500 ], [ "first", "second", "third" ], option)
  when "40FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 26000, 37000, 49000 ], [ "first", "second", "third" ], option)
  end
end

tyo_osa_free_calcs.each do |free_calc|
  build_tokyo_osaka(free_calc)
end

other_free_calcs.each do |free_calc|
  build_other_port(free_calc)
end








# # DataSet ================================================
# # === 基本情報 ================================
# @carrier = 2
# @dem_dry = 5
# @dem_not_dry = 6
# @det_id = 7
# @dem_port_array = ["ALL","[DEM ONLY]東京港/大阪港のみ"]
# @det_port_array = ["ALL"]

# # === DEM ===================================
# @dem = ["first", "second", "third"]
# @dem_price_array = [[
# # port = ALL
#   [7000, 13000, 20500], #20FT DRY
#   [14000, 26000, 41000], #40FT DRY
#   [14000, 26000, 41000], #40FT HighCube DRY
#   [12000, 24000, 36000], #20FT Reefer
#   [24000, 36000, 48000], #40FT HighCube Reefer
#   [12000, 24000, 36000], #20FT OpenTop
#   [24000, 36000, 48000], #40FT OpenTop
#   [12000, 24000, 36000], #20FT FlatRack
#   [24000, 36000, 48000] #40FT FlatRack
#   ],
#   [
# # port = "[DEM ONLY]東京港/大阪港のみ"
#   [7500, 13500, 22500], #20FT DRY
#   [15000, 27000, 45000], #40FT DRY
#   [15000, 27000, 45000], #40FT HighCube DRY
#   [12000, 24000, 36000], #20FT Reefer
#   [24000, 36000, 48000], #40FT HighCube Reefer
#   [12000, 24000, 36000], #20FT OpenTop
#   [24000, 36000, 48000], #40FT OpenTop
#   [12000, 24000, 36000], #20FT FlatRack
#   [24000, 36000, 48000] #40FT FlatRack
#   ]
# ]
# @dem_from_array = [1, 4, 7]
# @dem_to_array = [3, 6, MAX]
# # ===========================================

# # === DET ===================================
# @det = ["first", "second"]
# @det_price_array = [
#   [1000, 3000, 5000], #20FT DRY
#   [2000, 6000, 10000], #40FT DRY
#   [2000, 6000, 10000], #40FT HighCube DRY
#   [3000, 9000, 15000], #20FT Reefer
#   [6000, 18000, 30000], #40FT HighCube Reefer
#   [3000, 9000, 15000], #20FT OpenTop
#   [6000, 18000, 30000], #40FT OpenTop
#   [3000, 9000, 15000], #20FT FlatRack
#   [6000, 18000, 30000] #40FT FlatRack
# ]
# @det_from_array = [1, 5]
# @det_to_array = [4, MAX]
# # ===========================================

# # DET/DEM ===============================================
# # DEM first, second, thirdのデータをそれぞれ作っている =======
# def making_dem_range(type, i, port)
#   range = @dem[i]
#   price = port == "[DEM ONLY]東京港/大阪港のみ" ? @dem_price_array[1][type - 1][i] : @dem_price_array[0][type - 1][i]# 1~9番のコンテナタイプ。１番目は0番目のarrayを読ませるのでマイナス１。
#   from = @dem_from_array[i]
#   to = @dem_to_array[i]
#   free_calc_id = type.between?(1, 3) ? @dem_dry : @dem_not_dry # typeが1,2,3ならdry。分岐の5番がDEM dry、6はDEM not dry
#   Computing.create!( container_type: type, range: range, price: price, from: from, to: to, carrier_id: @carrier,
#     dem_det: "dem",
#     port: port,
#     free_calc_id: free_calc_id
#   )
# end

# # DET first, second のデータをそれぞれ作っている =======
# def making_det_range(type, i, port)
#   range = @det[i]
#   price = @det_price_array[type - 1][i]
#   from = @det_from_array[i]
#   to = @det_to_array[i]
#   free_calc_id = @det_id
#   Computing.create!( container_type: type, range: range, price: price, from: from, to: to, carrier_id: carrier,
#     dem_det: "det",
#     port: "ALL",
#     free_calc_id: free_calc_id
#   )
# end

# # RUNTIME ===============================================

# # === 9種類のコンテナタイプのレコードを作成する===
# 1.upto(9) do |type|
#   @dem_port_array.each do |port|
#     0.upto(@dem.size - 1){ |i| making_dem_range(type, i, port) }
#   end
#   @det_port_array.each do |port|
#     0.upto(@det.size - 1){ |i| making_dem_range(type, i, port) }
#   end
# end
