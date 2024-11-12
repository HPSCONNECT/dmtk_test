class BuildComputing

  def initialize(free_calc, dem_from, dem_to, prices, ranges, options={port: "all", service: "all"})
    @free_calc = free_calc
    @dem_from = dem_from
    @dem_to = dem_to
    @prices = prices
    @ranges = ranges
    @port = options[:port]
    @service = options[:service]
    create
  end

  def create
    @ranges.each_with_index do |range, index|
      from = @dem_from[index]
      to = @dem_to[index]
      price = @prices[index]
      Computing.create(
        from: from,
        to: to,
        price: price,
        free_calc: @free_calc,
        carrier: @free_calc.carrier,
        range: range,
        port: @port,
        service: @service
      )
    end
  end
end
