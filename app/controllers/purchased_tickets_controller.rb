class PurchasedTicketsController < ApplicationController
  before_action :authenticate_user!

  def new
  end

  def create
    plan = params[:plan]
    agree = params[:agree_terms] == "1"

    if plan.start_with?("Basic") && agree
      ticket_count = plan.include?("100") ? 100 : 200
      price = ticket_count == 100 ? 20000 : 30000

      PurchasedTicket.create!(
        company: current_user.company,
        user: current_user,
        ticket_count: ticket_count,
        price: price,
        status: true,
        purchased_date: Time.current
      )

      redirect_to root_path, notice: "#{plan} プランを購入しました"
    else
      # Enterpriseなどのプランは別の処理か、リダイレクトだけ
      redirect_to root_path, alert: "このプランでは購入処理は不要です"
    end
  end
end
