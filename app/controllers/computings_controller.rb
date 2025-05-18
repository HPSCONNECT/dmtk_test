class ComputingsController < ApplicationController
  include Validate

  def index
    @free_days = [ [ t("common.carrier_default"), "99" ], [ 7, "7" ], [ 14, "14" ], [ 21, "21" ], [ 28, "28" ] ]
    @carriers = Carrier.active_carriers
    free_calcs = FreeCalc.joins(:carrier).select(:name, :is_dem, :carrier_id, :start_count).group(:is_dem, :carrier_id, :start_count)
    @free_calcs = []

    free_calcs.each do |free_calc|
      @free_calcs << { name: free_calc.name, carrier_id: free_calc.carrier_id, is_dem: free_calc.is_dem, sentence: t("start_count.rule_#{free_calc.start_count.to_i}") }
    end
  end

  def search
    messages = access_denied_messages
    return render_error_response(messages) if messages.present?

    type_volume_hash = init_type_volume(search_params[:cntr_volume_set])
    container_types = type_volume_hash.keys
    is_dem = search_params[:dem_det] == "dem"

    @records = Computing.find_base_tariff(search_params, container_types, is_dem)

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

    if current_user && @is_basic
      used_ticket = UsedTicket.new(company: current_user.company)
      used_ticket.build_used_user(user_id: current_user.id)
      used_ticket.save
    else
      GuestIp.create(ip_address: @guest_ip, accessed_at: Time.current) unless @valid_contract_present && @is_enterprise
    end
  end

  private

  def render_error_response(messages)
    respond_to do |format|
      format.html { redirect_to :root }
      format.json { render json: { modal: user_signed_in?, status: :unprocessable_entity, message: messages.join("。") } }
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
        service: set_name(search_params[:service], "service"),
        port: set_name(search_params[:port], "port"),
        start: search_params[:start],
        finish: search_params[:finish],
        calc_method: set_name(FreeCalc.calc_methods.key(@calc_method.to_i), "calc_method"),
        carrier: @carrier_name,
        dem_det: search_params[:dem_det],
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
    cntr_volume_set&.each do |k, v|
      next if v.empty? || k.blank?
      type_volume_hash["#{k}"] = v.map { |i| i.to_i }.sum
    end
    type_volume_hash
  end

  def init_variables
    record = @records.first
    I18n.locale = search_params[:language] == "English" ? :en : :ja
    @start_count = t("start_count.rule_#{record.start_count.to_i}")
    @free_day = set_freeday(search_params[:free]&.to_i, record.free_day)
    @calc_method = record.calc_method.to_s
    @carrier_name = record.carrier_name
    @tariff = Utils::Tariff.new(@records).tariff_table # tariff = {"1"=>[3000, 6000, 9000, 0], "2"=>[5000, 7000, 12000, 0]}
    @range = Utils::Tariff.new(@records).range_table # range = {"1"=>[[1,10], [11,15], [15,999999], [0,0]], "2"=>[[1,10], [11,15], [15,999999], [0,0]]}
    @days_in_cy = (Date.parse(search_params[:start])..Date.parse(search_params[:finish])).to_a.map(&:to_s)
    @count_start_date = Date.parse(search_params[:start]) + @free_day&.day
    @incurred_days = Utils::CalcMethod.new(Date.parse(search_params[:start]), Date.parse(search_params[:finish]), @calc_method, @free_day).generate_incurred_days
  end

  def set_freeday(para_freeday, record_freeday)
    para_freeday == 99 ? record_freeday : para_freeday
  end

  def set_name(name, type)
    if type == "calc_method"
      t("common.#{name}")
    else
      case @carrier_name.downcase
      when "cosco"
        name == "Japan China Service" ? t("javascripts.cosco_service_1") : t("javascripts.cosco_service_2")
      when "wanhai"
        name == "Tokyo&Osaka" ? t("javascripts.wanhai_port_1") : t("javascripts.wanhai_port_2")
      when "tsline"
        name == "Tokyo&Osaka" ? t("javascripts.ts_port_1") : t("javascripts.ts_port_2")
      when "jinjiang"
        name == "Naha" ? t("javascripts.jj_port_1") : t("javascripts.jj_port_2")
      when "hapag"
        name == "Nagoya" ? t("javascripts.hapag_port_1") : t("javascripts.hapag_port_2")
      when "hmm"
        name == "Naha" ? t("javascripts.hmm_port_1") : t("javascripts.hmm_port_2")
      else
        "ALL"
      end
    end
  end
  # cntr_volume_set = {"1"=>["1", "3"], "2"=>["2"]}
  def search_params
    params.permit(:user_id, :company_id, :free, :dem_det, :language, :format, :port, :service, :start, :finish, :carrier, cntr_volume_set: {})
  end
end
