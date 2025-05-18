class PurchasedUser < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :purchased_ticket
end
