require_relative './build_computing'

@carrier = Carrier.where(name: "Heunga").first
other_free_calcs = @carrier.free_calcs.where(is_dem: true, port: "Except Naha")
naha_free_calcs = @carrier.free_calcs.where(is_dem: true, port: "Naha")

def build_other_port(free_calc)
  @free_calc = free_calc
  @dem_from_dry = [ 1, 7 ]
  @dem_to_dry = [ 6, MAX ]
  @dem_from_ref = [ 1, 7 ]
  @dem_to_ref = [ 6, MAX ]
  @dem_from_sp = [ 1, 7 ]
  @dem_to_sp = [ 6, MAX ]

  @twenty_d_price = [ 4000, 8000 ]
  @fourty_d_price = [ 6000, 12000 ] # 40FT DRY
  @hq_d_price = [ 6000, 12000 ] # 40FT HighCube DRY
  @twenty_r_price = [ 9000, 18000 ] # 20FT Reefer
  @hq_r_price = [ 13500, 27000 ] # 40FT HighCube Reefer
  @twenty_o_price = [ 9000, 18000 ] # 20FT OpenTop
  @hq_o_price = [ 13500, 27000 ] # 40FT OpenTop
  @twenty_f_price = [ 9000, 18000 ] # 20FT FlatRack
  @hq_f_price = [ 13500, 27000 ] # 40FT FlatRack
  @options = { port: "Except Naha", service: "ALL" }
  set_attr_computing
end

def build_naha(free_calc)
  @free_calc = free_calc
  @dem_from_dry = [ 1, 7 ]
  @dem_to_dry = [ 6, MAX ]
  @dem_from_ref = [ 1, 7 ]
  @dem_to_ref = [ 6, MAX ]
  @dem_from_sp = [ 1, 7 ]
  @dem_to_sp = [ 6, MAX ]

  @twenty_d_price = [ 4000, 8000 ]
  @fourty_d_price = [ 6000, 12000 ] # 40FT DRY
  @hq_d_price = [ 6000, 12000 ] # 40FT HighCube DRY
  @twenty_r_price = [ 9000, 18000 ] # 20FT Reefer
  @hq_r_price = [ 13500, 27000 ] # 40FT HighCube Reefer
  @twenty_o_price = [ 9000, 18000 ] # 20FT OpenTop
  @hq_o_price = [ 13500, 27000 ] # 40FT OpenTop
  @twenty_f_price = [ 9000, 18000 ] # 20FT FlatRack
  @hq_f_price = [ 13500, 27000 ] # 40FT FlatRack
  @options = { port: "Naha", service: "ALL" }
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
  build_other_port(free_calc)
end

naha_free_calcs.each do |free_calc|
  build_naha(free_calc)
end
