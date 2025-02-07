class Utils::Tariff
  def initialize(records)
    @grouped = records.group_by(&:container_type)
  end

  # {"1"=>[3000, 6000, 9000, 0], "2"=>[5000, 7000, 12000, 0]}
  def tariff_table
    result = @grouped.transform_values do |group|
      # priceを配列にして、足りない分を0で補充
      prices = group.map { |record| record["price"] }
      prices.fill(0, prices.size...4) # 足りない分を0で補充
    end
    result
  end

  # {"1"=>[[1,10], [11,15], [15,999999], [0,0]], "2"=>[[1,10], [11,15], [15,999999], [0,0]]}
  def range_table
    result = @grouped.transform_values do |group|
      # priceを配列にして、足りない分を0で補充
      ranges = group.map { |record| [ record["from"], record["to"] ] }
      ranges.fill([ 0, 0 ], ranges.size...4) # 足りない分を0で補充
    end
    result
  end
end
