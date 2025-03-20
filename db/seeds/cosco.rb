require_relative './set_attr_computing'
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
other_free_calcs = @carrier.free_calcs.where(is_dem: true, service: "Except Japan China Service")
jp_cn_free_calcs = @carrier.free_calcs.where(is_dem: true, service: "Japan China Service")

def build_japan_china(free_calc)
  @free_calc = free_calc
  @dem_from_dry = [ 1, 3, 8 ]
  @dem_to_dry = [ 2, 7, MAX ]

  @dem_from_ref = [ 1, 5, 8, 13 ]
  @dem_to_ref = [ 4, 7, 12, MAX ]

  @dem_from_sp = [ 1, 4, 9 ]
  @dem_to_sp = [ 3, 8, MAX ]

  @twenty_d_price = [ 3000, 6000, 12000 ] # 20FT DRY
  @fourty_d_price = [ 4500, 9000, 18000 ] # 40FT DRY
  @hq_d_price = [ 4500, 9000, 18000 ] # 40FT HighCube DRY

  @twenty_r_price = [ 5000, 9000, 18000, 36000 ] # 20FT Reefer
  @hq_r_price = [ 5000, 13500, 27000, 54000 ] # 40FT HighCube Reefer

  @twenty_o_price = [ 9000, 18000, 36000 ] # 20FT OpenTop
  @hq_o_price = [ 13500, 27000, 54000 ] # 40FT OpenTop
  @twenty_f_price = [ 9000, 18000, 36000 ] # 20FT FlatRack
  @hq_f_price = [ 13500, 27000, 54000 ] # 40FT FlatRack

  @options = { service: "Except Japan China Service", port: "ALL" }
  set_attr_computing
end

def build_other(free_calc)
  @free_calc = free_calc

  @dem_from_dry = [ 1, 3, 8 ]
  @dem_to_dry = [ 2, 7, MAX ]

  @dem_from_ref = [ 1, 4, 9 ]
  @dem_to_ref = [ 3, 8, MAX ]

  @dem_from_sp = [ 1, 4, 9 ]
  @dem_to_sp = [ 3, 8, MAX ]

  @twenty_d_price = [ 4000, 8000, 16000 ] # 20FT DRY
  @fourty_d_price = [ 6050, 12000, 24000 ] # 40FT DRY
  @hq_d_price = [ 6050, 12000, 24000 ] # 40FT HighCube DRY

  @twenty_r_price = [ 12000, 18000, 36000 ] # 20FT Reefer
  @hq_r_price = [ 18000, 27000, 54000 ] # 40FT HighCube Reefer

  @twenty_o_price = [ 12000, 18000, 36000 ] # 20FT OpenTop
  @hq_o_price = [ 18000, 27000, 54000 ] # 40FT OpenTop
  @twenty_f_price = [ 12000, 18000, 36000 ] # 20FT FlatRack
  @hq_f_price = [ 18000, 27000, 54000 ] # 40FT FlatRack
  @options = { service: "Japan China Service", port: "ALL" }
  set_attr_computing
end

def set_attr_computing
  SetAttrComputing.new(
    @free_calc,
    {
      dry: @dem_from_dry,
      sp: @dem_from_sp,
      ref: @dem_from_ref
    },
    {
      dry: @dem_to_dry,
      sp: @dem_to_sp,
      ref: @dem_to_ref
    },
    {
      twenty_dry: @twenty_d_price,
      fourty_dry: @fourty_d_price,
      hq_dry: @hq_d_price,
      twenty_ref: @twenty_r_price,
      hq_ref: @hq_r_price,
      twenty_op: @twenty_o_price,
      hq_op: @hq_o_price,
      twenty_fr: @twenty_f_price,
      hq_fr: @hq_f_price
    },
    @options
  )
end

other_free_calcs.each do |free_calc|
  build_japan_china(free_calc)
end

jp_cn_free_calcs.each do |free_calc|
  build_other(free_calc)
end
