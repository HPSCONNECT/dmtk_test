class PurchasedTicket < ApplicationRecord
  belongs_to :company
  has_one :purchased_user, dependent: :destroy

  def self.build_for(company:, user_id:, ticket_count:, price:)
    ticket = new(
      company: company,
      ticket_count: ticket_count,
      price: price,
      status: true,
      purchased_date: Time.current
    )
    ticket.build_purchased_user(user_id: user_id)
    ticket
  end
end
