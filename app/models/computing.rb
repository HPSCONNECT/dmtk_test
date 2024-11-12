class Computing < ApplicationRecord
  belongs_to :carrier
  belongs_to :free_calc

  class << self
    def find_base_tariff(data, container_types)
      Computing.joins(:free_calc, :carrier).where(
        carrier_id: data[:carrier],
        service: data[:service],
        port: data[:port],
        free_calcs: {container_type: container_types}
      ).select("
        carriers.name AS carrier_name,
        free_calcs.container_type as container_type,
        free_calcs.start_count as start_count,
        free_calcs.free_day as free_day,
        free_calcs.calc_method as calc_method,
        free_calcs.start_count as start_count
        computings.*")
    end

    def validating(params, record)
      messages = []
      if params.blank?
        messages << "入力データ異常"
      else
        params.each { |k, v| messages << "未選択の値があります" if params.values_at(k) == [""] }
        messages << "Pick日が起算日よりも前に設定されてます" if params[:start] > params[:finish]
      end
      messages.uniq
    end
  end
end
