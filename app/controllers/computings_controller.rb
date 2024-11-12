class ComputingsController < ApplicationController
  require './lib/utils/amount'
  require './lib/utils/each_day'
  require './lib/utils/range'
  require './lib/utils/tariff'

  def index
    @carriers = Carrier.where(active_flg: 1)
  end

  def search
    messages = Computing.validating(date_params) # jsからのデータをvalidatingする
    type_volume_hash = init_type_volume(date_params[:cntr_volume_set])
    container_types = type_volume_hash.keys
    
    records = Computing.find_base_tariff(date_params, container_types)
    if records.blank?
      messages << "データが揃ってません。船社条件かコンテナタイプを再選択してください。"
    end

    # recordsはfirst~fourthまでの４種類かthirdまでの３種類
    if messages.empty?
      records.each do |record|
        start_count = record.free_calc.start_count
        free = record.free_calc.free_day
        calc_method = record.first.free_calc.calc_method
        start_count = record.first.free_calc.start_count
      end


      # Tariffを配列に持たせる
      # 例）["SITC", "dem", "20FT DRY", ALL, 3000, 6000, 9000, 12000]
      # 4段階目がない例）["SITC", "dem", "20FT DRY", ALL, 3000, 6000, 9000, 0]
      tariff = Utils::Tariff.new(records).tariff_table


      # 日数のレンジを４段階で抽出する
      # 例）["SITC", "dem", "20FT DRY", ALL, [1, 7], [8, 15], [15, 20], [21, 999999]]
      # 4段階目がない例）["SITC", "dem", "20FT DRY", ALL, [1, 10], [11, 15], [15, 999999], [0, 0]]
      range = Utils::Range.new(records).date_range

      # レンジごとに日数のDate型で配列に格納し、二重配列にする
      # 例）["SITC", "dem", "20FT DRY", ALL, [first date], [second date], [third date], [fourth date] ]
      # 4段階目がない例）["SITC", "dem", "20FT DRY", ALL, [first date], [second date], [third date], [] ]
      each_day = Utils::EachDay.new(date_params, range, calc_method, free).period

      # レンジごとにtariffとeach_dayの日数を掛けて金額をそれぞれ数値型で格納。レンジがなかった場合には0が入る。
      # 例）["SITC", "dem", "20FT DRY", "ALL", 9000, 24000, 63000, 60000]
      # 4段階目がない例）["SITC", "dem", "20FT DRY", "ALL", 9000, 24000, 63000, 0]
      volume = date_params[:volume].to_i
      amount = Utils::Amount.new(tariff, each_day, volume).calc
      message = "正常に表示されました"
      job = true
    else
      tariff = empty_array[:tariff]
      # range = empty_array[:range]
      each_day = empty_array[:each_day]
      amount = empty_array[:amount]
      message = messages.join("。")
      start_count = ""
      job = false
    end

    respond_to do |format| # リクエスト形式によって処理を切り分ける
      format.html { redirect_to :root }
      format.json { render json: break_down(tariff, date_params, each_day, amount, message, job, free, calc_method, start_count) }
    end
  end

  private

  # return {"2"=>2, "3"=>5}
  def init_type_volume(cntr_volume_set)
    # jsでコンテナタイプごとにハッシュに格納している。kは常にuniq
    type_volume_hash = {}
    cntr_volume_set.map do |k,v|
      next if v.empty? || k.blank?
      type_volume_hash["#{k}"] = v.map{ |i| i.to_i }.sum
    end
    type_volume_hash
  end

  def empty_array 
    {
    tariff: ["", "", "", "", 0, 0, 0, 0],
    # range: ["", "", "", "", [0,0], [0,0], [0,0], [0,0]],
    each_day: ["", "", "", "", [], [], [], []],
    amount: ["", "", "", "", 0, 0, 0, 0],
    volume: 0,
    start_count: ""
    }
  end

  def convert(data)
    data == [] ? "" : data
  end

  def port_convert(port, carrier)
    case carrier
    when "WanHai"
      port.upcase == "ALL" ? "東京港か大阪港以外" : "東京港か大阪港"
    when "JinJiang"
      port.upcase == "ALL" ? "那覇以外の日本全港" : "那覇"
    when "YangMing"
      "日本全港（但し：植検必要な貨物で、積み地がUSA/CANADA以外）"
    else
      port.upcase == "ALL" ? "日本全港" : ""
    end
  end

  def service_convert(service, carrier)
    case carrier
    when "Cosco"
      service == "Japan China Service" ? "日中航路" : "日中航路以外"
    end
  end

  def free_period(start, finish, each_day, free)
    # each_day[4]がfirst_each_dayで、最初の日付の１日前
    if free == 0
      ["フリータイムはありません", ""]
    else
      each_day.blank? ? [start, finish] : [start, (each_day[0] - 1)]
    end
  end

  def date_params
    params.permit(:format, :port, :service, :start, :finish, :carrier, cntr_volume_set: {})
  end

  def break_down(tariff, date_params, each_day, amount, message, job, free, calc_method, start_count)
    {
    # ajaxに送り返すdataを、ハッシュで格納
    start: date_params[:start],
    finish: date_params[:finish],
    volume: date_params[:volume],
    carrier: tariff[0],
    service: service_convert(tariff[1], tariff[0]),
    type: FreeCalc::TYPE.key(tariff[2]),
    port: port_convert(tariff[3], tariff[0]),
    free: free,
    free_period: free_period(date_params[:start], date_params[:finish], each_day[4], free),
    first_tariff: tariff[4]&.to_formatted_s(:delimited),
    second_tariff: tariff[5]&.to_formatted_s(:delimited),
    third_tariff: tariff[6]&.to_formatted_s(:delimited),
    fourth_tariff: tariff[7]&.to_formatted_s(:delimited),
    first_each_day: [convert(each_day[4]), each_day[4].size],
    second_each_day: [convert(each_day[5]), each_day[5].size],
    third_each_day: [convert(each_day[6]), each_day[6].size],
    fourth_each_day: [convert(each_day[7]), each_day[7].size],
    first_amount: amount[4]&.to_formatted_s(:delimited),
    second_amount: amount[5]&.to_formatted_s(:delimited),
    third_amount: amount[6]&.to_formatted_s(:delimited),
    fourth_amount: amount[7]&.to_formatted_s(:delimited),
    total_amount: amount[4..7].sum&.to_formatted_s(:delimited),
    first_display: amount[4].zero? ? false : true,
    second_display: amount[5].zero? ? false : true,
    third_display: amount[6].zero? ? false : true,
    fourth_display: amount[7].zero? ? false : true,
    message: message,
    job: job,
    calc: calc_method,
    start_count: start_count
  }
  end
end
