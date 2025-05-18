class EnterpriseContract < ApplicationRecord
  has_many :opened_ips, dependent: :destroy
end
