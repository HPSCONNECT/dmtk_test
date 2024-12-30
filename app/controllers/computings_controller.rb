class ComputingsController < ApplicationController
  include Validate
  
  def index
    @carriers = FreeCalc.active_carriers
    @start_counts = @carriers.map{ |carrier| [t("start_count.rule_#{carrier.start_count.to_i}"), carrier.carrier_id]}
  end

  def search
    messages = validate_params(search_params) # エラーハンドリングメソッドに委譲
    return render_error_response(messages) if messages.present?
  
    type_volume_hash = init_type_volume(search_params[:cntr_volume_set])
    container_types = type_volume_hash.keys
 
    @records = Computing.find_base_tariff(search_params, container_types)
    if @records.blank?
      messages << "データが揃ってません。船社条件かコンテナタイプを再選択してください。"
      return render_error_response(messages)
    end
  
    # Recordsの検証を実行
    messages += validate_records(@records)
    return render_error_response(messages) if messages.present?
  
    # 正常時の処理
    init_variables
    calendar = Utils::Calendar.new(@tariff, @range, @days_in_cy, @count_start_date, @free_day, 
                                   Date.parse(search_params[:start]), Date.parse(search_params[:finish]), 
                                   type_volume_hash, @calc_method).generate
    amount = Utils::Amount.new(@incurred_days, @range, @tariff, type_volume_hash).generate
  
    respond_to_success(calendar, amount)
  end
  
  private

  def render_error_response(messages)
    respond_to do |format|
      format.html { redirect_to :root }
      format.json { render json: {status: :unprocessable_entity, message: messages.join("。")}}
    end
  end
  
  def respond_to_success(calendar, amount)
    respond_to do |format|
      format.html { redirect_to :root }
      format.json { render json: {
        amount_summary: amount,
        calendar_events: calendar,
        start_count: @start_count,
        free_day: @free_day,
        service: search_params[:service],
        port: search_params[:port],
        start: search_params[:start],
        finish: search_params[:finish],
        calc_method: FreeCalc.calc_methods.key(@calc_method.to_i),
        carrier: @carrier_name,
        total_amount: calendar.values.last[:compute_total_by_the_day],
        status: :ok,
        message: "success"
        }
      }
    end
  end

  # return {"2"=>2, "3"=>5}
  def init_type_volume(cntr_volume_set)
    # jsでコンテナタイプごとにハッシュに格納している。kは常にuniq
    type_volume_hash = {}
    cntr_volume_set&.each do |k,v|
      next if v.empty? || k.blank?
      type_volume_hash["#{k}"] = v.map{ |i| i.to_i }.sum
    end
    type_volume_hash
  end

  def init_variables
    record = @records.first
    I18n.locale = search_params[:language] == "English" ? :en : :ja
    @start_count = t("start_count.rule_#{record.start_count.to_i}")    
    @free_day = record.free_day
    @calc_method = record.calc_method.to_s
    @carrier_name = record.carrier_name
    @tariff = Utils::Tariff.new(@records).tariff_table # tariff = {"1"=>[3000, 6000, 9000, 0], "2"=>[5000, 7000, 12000, 0]}
    @range = Utils::Tariff.new(@records).range_table # range = {"1"=>[[1,10], [11,15], [15,999999], [0,0]], "2"=>[[1,10], [11,15], [15,999999], [0,0]]}
    @days_in_cy = (Date.parse(search_params[:start])..Date.parse(search_params[:finish])).to_a.map(&:to_s)
    @count_start_date = Date.parse(search_params[:start]) + @free_day.day
    @incurred_days = Utils::CalcMethod.new(Date.parse(search_params[:start]), Date.parse(search_params[:finish]), @calc_method, @free_day).generate_incurred_days
  end

  # cntr_volume_set = {"1"=>["1", "3"], "2"=>["2"]}
  def search_params
    params.permit(:language, :format, :port, :service, :start, :finish, :carrier, cntr_volume_set: {})
  end
end
