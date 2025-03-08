class Utils::Amount
  def initialize(incurred_days, ranges, tariff, type_volume_hash)
    @incurred_days = incurred_days
    @ranges = ranges
    @tariff = tariff
    @type_volume_hash = type_volume_hash
  end

  def generate
    incurred_summary = {}
    @ranges.each do |cntr_type, range|
      tariff = @tariff[cntr_type]
      cntr_type_name = FreeCalc::SHORTEN_TYPE.key(cntr_type.to_i).to_s
      incurred_summary[cntr_type_name] = {
        first_days: 0, second_days: 0, third_days: 0, fourth_days: 0,
        first_tariff: tariff[0], second_tariff: tariff[1], third_tariff: tariff[2], fourth_tariff: tariff[3],
        volume: @type_volume_hash[cntr_type.to_s],
        cntr_type: cntr_type_name
      }

      @incurred_days.each.with_index(1) do |_, index|
        whichone = range.find_index { |start_val, end_val| (start_val..end_val).cover?(index) }
        key = %i[first_days second_days third_days fourth_days][whichone]

        incurred_summary[cntr_type_name][key] += 1
      end
    end
    incurred_summary
  end
end
