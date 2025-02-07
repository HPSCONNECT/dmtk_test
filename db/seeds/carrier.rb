0.upto(CARRIERS.size) { |c|
  break if CARRIERS[c].blank?
  name = CARRIERS[c]
  next if Carrier.where(name: name).present?
  Carrier.create!(name: name, active_flag: 1)
}
