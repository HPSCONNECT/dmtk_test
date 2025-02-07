require_relative './build_computing'
@carrier = Carrier.where(name: "CMACGM").first

free_calcs = @carrier.free_calcs.where(is_dem: true)

def build(free_calc)
  dem_from_dry = [ 1, 4, 15, 30 ]
  dem_to_dry = [ 3, 14, 29, MAX ]
  dem_from_ref = [ 1, 4, 8, 12 ]
  dem_to_ref = [ 3, 7, 11, MAX ]
  dem_from_sp = [ 1, 4, 8, 12 ]
  dem_to_sp = [ 3, 7, 11, MAX ]

  twenty_d_price = [ 6500, 11500, 14800, 29700 ]
  fourty_d_price = [ 10200, 16000, 21200, 42400 ] # 40FT DRY
  hq_d_price = [ 10200, 16000, 21200, 42400 ] # 40FT HighCube DRY
  twenty_r_price = [ 14000, 21500, 38300, 76500 ] # 20FT Reefer
  hq_r_price = [ 20900, 31000, 57500, 115000 ] # 40FT HighCube Reefer
  twenty_o_price = [ 14000, 21500, 38300, 76500 ] # 20FT OpenTop
  hq_o_price = [ 20900, 31000, 57500, 115000 ] # 40FT OpenTop
  twenty_f_price = [ 14000, 21500, 38300, 76500 ] # 20FT FlatRack
  hq_f_price = [ 20900, 31000, 57500, 115000 ] # 40FT FlatRack

  normal_range = [ "first", "second", "third" ]
  long_range = [ "first", "second", "third", "fourth" ]

  case free_calc.container_type
  when "20FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, twenty_d_price, twenty_d_price.length == 3 ? normal_range : long_range)
  when "40FT DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, fourty_d_price, fourty_d_price.length == 3 ? normal_range : long_range)
  when "40FT HighCube DRY"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, hq_d_price, hq_d_price.length == 3 ? normal_range : long_range)
  when "20FT Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_from_ref, twenty_r_price, twenty_r_price.length == 3 ? normal_range : long_range)
  when "40FT HighCube Reefer"
    BuildComputing.new(free_calc, dem_from_ref, dem_to_ref, hq_r_price, hq_r_price.length == 3 ? normal_range : long_range)
  when "20FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, twenty_o_price, twenty_o_price.length == 3 ? normal_range : long_range)
  when "40FT OpenTop"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, hq_o_price, hq_o_price.length == 3 ? normal_range : long_range)
  when "20FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, twenty_f_price, twenty_f_price.length == 3 ? normal_range : long_range)
  when "40FT FlatRack"
    BuildComputing.new(free_calc, dem_from_dry, dem_to_dry, hq_f_price, hq_f_price.length == 3 ? normal_range : long_range)
  end
end

free_calcs.each { |free_calc| build(free_calc) }
