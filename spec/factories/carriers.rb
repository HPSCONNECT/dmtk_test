FactoryBot.define do
  factory :carrier do
    sequence(:name, "carrier_1")
    active_flag { true }
  end
end
