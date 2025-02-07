class Utils::Calendar
  def initialize(tariff, range, days_in_cy, count_start_date, free_day, start_date, finish_date, type_volume_hash, calc_method)
    @calendar = {}
    @free_day_count = 0
    @compute_total_by_the_day = []
    @days_in_cy = (start_date..finish_date).to_a.map(&:to_s)
    @type_volume_hash = type_volume_hash
    @tariff = tariff
    @range = range
    @count_start_date = Utils::CalcMethod.new(start_date, finish_date, calc_method, free_day).generate_count_start_date
  end

  def generate
    @days_in_cy.each.with_index(1) do |date, index|
      @calendar["#{date}"] = {}

      if Date.parse(date) <= @count_start_date
        @calendar["#{date}"][:compute_total_by_the_day] = 0
        @calendar["#{date}"][:compute_elements] = {
          day: nil,
          details: [ {
            group: "free" + free_day_group(@free_day_count, Date.parse(date) == @count_start_date)
          } ]
        }
        @free_day_count += 1
      else
        billing_day = (Date.parse(date) - @count_start_date).to_i
        compute_elements = Utils::Compute.new({ tariff: @tariff, range: @range, billing_day: billing_day, type_volume_hash: @type_volume_hash, elements: {} }, "element").build_element
        compute_total_in_this_day = Utils::Compute.new({ elements: compute_elements }, "calendar").compute_total_in_this_day
        @calendar["#{date}"][:compute_elements] = compute_elements
        @compute_total_by_the_day << compute_total_in_this_day
        @calendar["#{date}"][:compute_total_by_the_day] = @compute_total_by_the_day.sum
      end
    end
    @calendar
  end

  def free_day_group(free_day_count, is_free_day_last)
    if is_free_day_last
      "Finish"
    elsif free_day_count == 0
      "Start"
    else
      "Between"
    end
  end
end
