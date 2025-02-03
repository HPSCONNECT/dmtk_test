class Utils::CalcMethod
  def initialize(start_date, finish_date, calc_method, free_day)
    @start_date = start_date
    @finish_date = finish_date
    @calc_method = calc_method
    @free_day = free_day
    holidays = HolidayJp.between(@start_date, @finish_date)

    if FreeCalc.calc_methods.key(@calc_method.to_i) == "working_day"
      @sat_sun_holidays_count = (@start_date..(@start_date + @free_day.day)).to_a.map do |date|
        [0, 6].include?(date.wday) || holidays.map(&:date).include?(date) || is_end_new_year_holiday?(date) ? date : nil
      end.compact.length
    elsif FreeCalc.calc_methods.key(@calc_method.to_i) == "half_working_day"
      @holidays_count = (@start_date..(@start_date + @free_day.day)).to_a.map do |date|
        holidays.map(&:date).include?(date) || is_end_new_year_holiday?(date) ? date : nil
      end.compact.length
    end
  end

  # reeferがフリータイム０日がある。なので@start_date + @free_day.day - 1したいができなかった。
  # start_dateがfinish_dateより後なら、[]を返す
  def generate_incurred_days
    if FreeCalc.calc_methods.key(@calc_method.to_i) == "working_day"
      result = (@start_date + @sat_sun_holidays_count.days + @free_day.days .. @finish_date).to_a
    elsif FreeCalc.calc_methods.key(@calc_method.to_i) == "half_working_day"
      result = (@start_date + @holidays_count.days + @free_day.days .. @finish_date).to_a
    else
      result = ((@start_date + @free_day.day)..@finish_date).to_a
    end
    result
  end

  def generate_count_start_date
    if FreeCalc.calc_methods.key(@calc_method.to_i) == "working_day"
      result = @start_date + @sat_sun_holidays_count.days + @free_day.days - 1
    elsif FreeCalc.calc_methods.key(@calc_method.to_i) == "half_working_day"
      result = @start_date + @holidays_count.days + @free_day.days - 1
    else
      result = @start_date + @free_day.day - 1
    end
    result
  end

    # 三が日をHolidayとする判定ロジック
  def is_end_new_year_holiday?(date)
    date.month == 1 && date.day <= 3 || date.month == 12 && date.day == 31
  end
end
