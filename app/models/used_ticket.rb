class UsedTicket < ApplicationRecord
  belongs_to :company
  has_one :used_user, dependent: :destroy
end
