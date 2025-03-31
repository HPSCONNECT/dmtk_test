require_relative './build_computing'

@carrier = Carrier.where(name: "ONE").first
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


free_calcs = @carrier.free_calcs.where(is_dem: true)

def build(free_calc)
  dem_from_dry = [ 1, 5, 10, 15 ]
  dem_to_dry = [ 4, 9, 14, MAX ]
  dem_from_ref = []
  dem_to_ref = []

  case free_calc.container_type
  when "20FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 5300, 12600, 21100, 31700 ], [ "first", "second", "third", "fourth" ])
  when "40FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 7900, 19000, 31600, 47400 ], [ "first", "second", "third", "fourth" ])
  when "40FT HighCube DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 7900, 19000, 31600, 47400 ], [ "first", "second", "third", "fourth" ])
  when "20FT Reefer"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 11600, 25300, 42100, 63200 ], [ "first", "second", "third", "fourth" ])
  when "40FT HighCube Reefer"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 17300, 37900, 63200, 94800 ], [ "first", "second", "third", "fourth" ])
  when "20FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 11600, 25300, 42100, 63200 ], [ "first", "second", "third", "fourth" ])
  when "40FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 17300, 37900, 63200, 94800 ], [ "first", "second", "third", "fourth" ])
  when "20FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 11600, 25300, 42100, 63200 ], [ "first", "second", "third", "fourth" ])
  when "40FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, [ 17300, 37900, 63200, 94800 ], [ "first", "second", "third", "fourth" ])
  end
end

free_calcs.each { |free_calc| build(free_calc) }











# carrier = 1
# port = "ALL"

# # DataSet ================================================
# # === DEM ===================================
# dem = ["first", "second", "third"]
# dem_price_array = [

# ]
# dem_from_array = [1, 5, 10]
# dem_to_array = [4, 9, MAX]
# # ===========================================

# # === DET ===================================
# det = ["first", "second", "third"]
# det_price_array = [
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
# det_from_array = [1, 5, 10]
# det_to_array = [4, 9, MAX]
# # ===========================================

# # RUNTIME ===============================================

# # === 9種類のコンテナタイプのレコードを作成する===
# 1.upto(9) do |type|
#   # === DEM first, second, thirdのデータをそれぞれ作っている ===
#   0.upto(dem.size - 1){ |i|
#     range = dem[i]
#     price = dem_price_array[type - 1][i] # 1~9番のコンテナタイプ。１番目は0番目のarrayを読ませるのでマイナス１。
#     from = dem_from_array[i]
#     to = dem_to_array[i]
#     free_calc_id = type.between?(1, 3) ? 2 : 3 # typeが1,2,3ならdry。分岐の2番がDEM dry、3はDEM not dry
#     Computing.create!( container_type: type, range: range, price: price, port: port, from: from, to: to, carrier_id: carrier,
#       dem_det: "dem",
#       free_calc_id: free_calc_id
#     )
#   }
#   # =======================================================

#   # === DET first, second, thirdのデータをそれぞれ作っている ===
#   0.upto(det.size - 1){ |i|
#     range = det[i]
#     price = det_price_array[type - 1][i] # 1~9番のコンテナタイプ。１番目は0番目のarrayを読ませるのでマイナス１。
#     from = det_from_array[i]
#     to = det_to_array[i]
#     Computing.create!( container_type: type, range: range, price: price, port: port, from: from, to: to, carrier_id: carrier,
#       dem_det: "det",
#       free_calc_id: 4 # DETは１択なんで一律で４番
#     )
#   }
#   # =======================================================
# end
