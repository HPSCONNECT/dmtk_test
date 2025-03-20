class Computing < ApplicationRecord
  belongs_to :free_calc

  class << self
    def find_base_tariff(data, container_types, is_dem)
      Computing.joins(free_calc: :carrier)
      .where(
        service: data[:service],
        port: data[:port],
        free_calcs: { 
          carrier_id: data[:carrier],
          container_type: container_types,
          is_dem: is_dem
        }
      )
      .select("
        carriers.name as carrier_name,
        free_calcs.container_type as container_type,
        free_calcs.start_count as start_count,
        free_calcs.free_day as free_day,
        free_calcs.calc_method as calc_method,
        computings.*
      ")
      .order("free_calcs.container_type, computings.from")
    end
  end
end
