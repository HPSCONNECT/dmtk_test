class BuildDetComputing
  def initialize(free_calc, from, to, prices, ranges, options = { port: "ALL", service: "ALL" })
    @free_calc = free_calc
    @from = from
    @to = to
    @prices = prices
    @ranges = ranges
    @port = options[:port]
    @service = options[:service]
    create
  end

  def create
    @ranges.each_with_index do |range, index|
      from = @from[index]
      to = @to[index]
      price = @prices[index]

      Computing.create!(
        from: from,
        to: to,
        price: price,
        free_calc: @free_calc,
        range: range,
        port: @port,
        service: @service
      )
    end
  end
end
