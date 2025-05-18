module Validate
  extend ActiveSupport::Concern

  # 検証メソッドを統一
  def validate_params(params)
    messages = []

    # パラメータが空の場合
    if params[:start].blank? || params[:finish].blank?
      messages << "入力データ異常"
    else
      # 未選択の値があるかをチェック
      params.each do |k, v|
        messages << "未選択の値があります" if v.blank?
      end

      # 日付の範囲を確認
      if params[:start].present? && params[:finish].present? && Date.parse(params[:start]) > Date.parse(params[:finish])
        messages << "Pick日が起算日よりも前に設定されてます"
      end
    end

    messages.uniq
  rescue ArgumentError
    [ "無効な日付形式が指定されています" ]
  end

  # レコードの検証
  def validate_records(records)
    errors = []
    start_count = records.map(&:start_count)
    free = records.map(&:free_day)
    calc_method = records.map(&:calc_method)
    unless [ start_count.uniq.length, free.uniq.length, calc_method.uniq.length ].all? { |len| len == 1 }
      errors << "データ登録異常"
    end

    errors
  end

  def allow_access?(ip)
    GuestIp.where(ip_address: ip)
           .where('accessed_at >= ?', 24.hours.ago)
           .count < 2
  end
end
