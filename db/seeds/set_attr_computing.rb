require_relative './build_computing'
class SetAttrComputing
  def initialize(free_calc, dem_from, dem_to, prices, options = { port: "all", service: "all" })
    normal_range = [ "first", "second", "third" ]
    long_range = [ "first", "second", "third", "fourth" ]
    case free_calc.container_type&.upcase
    when "20FT DRY"
      ranges = prices[:twenty_dry].length == 3 ? normal_range : long_range
      BuildComputing.new(free_calc, dem_from[:dry], dem_to[:dry], prices[:twenty_dry], ranges, options)
    when "40FT DRY"
      ranges = prices[:fourty_dry].length == 3 ? normal_range : long_range
      BuildComputing.new(free_calc, dem_from[:dry], dem_to[:dry], prices[:fourty_dry], ranges, options)
    when "40FT HIGHCUBE DRY"
      ranges = prices[:hq_dry].length == 3 ? normal_range : long_range
      BuildComputing.new(free_calc, dem_from[:dry], dem_to[:dry], prices[:hq_dry], ranges, options)
    when "20FT REEFER"
      ranges = prices[:twenty_ref].length == 3 ? normal_range : long_range
      BuildComputing.new(free_calc, dem_from[:ref], dem_to[:ref], prices[:twenty_ref], ranges, options)
    when "40FT HIGHCUBE REEFER"
      ranges = prices[:hq_ref].length == 3 ? normal_range : long_range
      BuildComputing.new(free_calc, dem_from[:ref], dem_to[:ref], prices[:hq_ref], ranges, options)
    when "20FT OPENTOP"
      ranges = prices[:twenty_op].length == 3 ? normal_range : long_range
      BuildComputing.new(free_calc, dem_from[:sp], dem_to[:sp], prices[:twenty_op], ranges, options)
    when "40FT OPENTOP"
      ranges = prices[:hq_op].length == 3 ? normal_range : long_range
      BuildComputing.new(free_calc, dem_from[:sp], dem_to[:sp], prices[:hq_op], ranges, options)
    when "20FT FLATRACK"
      ranges = prices[:twenty_fr].length == 3 ? normal_range : long_range
      BuildComputing.new(free_calc, dem_from[:sp], dem_to[:sp], prices[:twenty_fr], ranges, options)
    when "40FT FLATRACK"
      ranges = prices[:hq_fr].length == 3 ? normal_range : long_range
      BuildComputing.new(free_calc, dem_from[:sp], dem_to[:sp], prices[:hq_fr], ranges, options)
    end
  end
end
