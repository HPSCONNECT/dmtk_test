class Utils::Compute
  def initialize(options, method)
      @computing_elements = options[:elements]

    if method = "build_element"
      @tariff = options[:tariff]
      @range = options[:range]
      @billing_day = options[:billing_day]
      @type_volume_hash = options[:type_volume_hash]    
    end
  end

  # total
  # return 25000 integer 
  def compute_total_in_this_day
    return 0 unless @computing_elements[:details].present?
    total = @computing_elements[:details].sum do |item|
      item[:add_amount]
    end
    total
  end

  # @computing_elements
  # return {day: 2, 
  #         details: [
  #           {volume: 2, tariff: 3000, type: 2, group: "firstStart", type: "20FT DRY", add_amount: 4000}, 
  #           {volume: 1, tariff: 4000, type: 1, group: "firstStart", type: "40FT DRY", add_amount: 12100}
  #         ]
  #        }
  def build_element
    @computing_elements = {
      day: @billing_day,
      details: []
    }
    @type_volume_hash.each do |cntr_type, volume|
      # 判定中の日付が、どのrangeに入っているかをindexで取得　例：[[1,3], [4, 6], [7, 15], [16, 999999]]で、@billing_dayが10なら、2を返す
      index = @range[cntr_type.to_i].find_index { |range| range[0] <= @billing_day && @billing_day <= range[1] }
      @computing_elements[:details] << {
        group: FreeCalc::GROUP.key(index).to_s + group(@range[cntr_type.to_i][index], @billing_day),
        volume: volume,
        tariff: @tariff[cntr_type.to_i][index],
        type: FreeCalc::TYPE.key(cntr_type.to_i).to_s,
        add_amount: volume.to_i * @tariff[cntr_type.to_i][index].to_i
      }
    end
    @computing_elements
  end

  # return string
  def group(arr, billing_day)
    start, finish = arr[0], arr[1]
    if billing_day == start
      "Start"
    elsif billing_day == finish
      "Finish"
    else
      "Between"
    end
  end
end
