class UsedUser < ApplicationRecord
  belongs_to :user, optional: true
  belongs_to :used_ticket
end
