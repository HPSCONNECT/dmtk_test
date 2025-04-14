require_relative './build_computing'

class SetAttrComputing
  def initialize(free_calc, dem_from, dem_to, prices, options = { port: "ALL", service: "ALL" })
    @free_calc = free_calc
    @dem_from = dem_from
    @dem_to = dem_to
    @prices = prices
    @options = options
    @normal_range = [ "first", "second", "third" ]
    @long_range = [ "first", "second", "third", "fourth" ]
    @short_range = [ "first", "second" ] # short_rangeを追加

    case @free_calc.container_type&.upcase
    when "20FT DRY"
      create_computing(:twenty_dry, :dry)
    when "40FT DRY"
      create_computing(:fourty_dry, :dry)
    when "40FT HIGHCUBE DRY"
      create_computing(:hq_dry, :dry)
    when "20FT REEFER"
      create_computing(:twenty_ref, :ref)
    when "40FT HIGHCUBE REEFER"
      create_computing(:hq_ref, :ref)
    when "20FT OPENTOP"
      create_computing(:twenty_op, :sp)
    when "40FT OPENTOP"
      create_computing(:hq_op, :sp)
    when "20FT FLATRACK"
      create_computing(:twenty_fr, :sp)
    when "40FT FLATRACK"
      create_computing(:hq_fr, :sp)
    end
  end

  private

  # 引数で渡されたタイプとドライ/リーファ/スペシャルな範囲でBuildComputingを作成
  def create_computing(container_key, dem_type)
    ranges = select_ranges(container_key)
    BuildComputing.new(@free_calc, @dem_from[dem_type], @dem_to[dem_type], @prices[container_key], ranges, @options)
  end

  # rangeを選択するためのメソッド
  def select_ranges(container_key)
    # 特定の条件でrangesを決定
    case @prices[container_key].length
    when 2
      @short_range
    when 3
      @normal_range
    else
      @long_range
    end
  end
end
