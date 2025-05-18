class PurchasedTicketsController < ApplicationController
  before_action :authenticate_user!

  def new
  end

  def create
    @plan = params[:plan]
    @agree = params[:agree_terms] == "1"
  
    unless @agree
      return redirect_to new_purchased_ticket_path, alert: "利用規約に同意してから購入してください"
    end
  
    if basic_plan_purchase?
      process_basic_plan_purchase
    elsif enterprise_plan_request?
      process_enterprise_plan_request
    else
      redirect_to root_path, notice: "このプランでは購入処理は不要です"
    end
  end
  
  private
  
  def basic_plan_purchase?
    @plan.downcase.start_with?("basic") && (@is_discussing || @is_basic)
  end
  
  def enterprise_plan_request?
    @plan.downcase.start_with?("enterprise") && @is_basic
  end
  
  def ticket_count
    @plan.include?("100") ? 100 : 200
  end
  
  def ticket_price
    ticket_count == 100 ? 20000 : 30000
  end
  
  def process_basic_plan_purchase
    ActiveRecord::Base.transaction do
      purchased_ticket = PurchasedTicket.build_for(
        company: current_user.company,
        user_id: current_user.id,
        ticket_count: ticket_count,
        price: ticket_price
      )
  
      if purchased_ticket.save!
        TicketMailer.ticket_purchased(current_user, ticket_count).deliver_later
        redirect_to root_path, notice: "#{@plan} を購入しました"
      else
        raise ActiveRecord::Rollback
      end
    rescue => e
      flash[:alert] = "購入に失敗しました: #{e.message}"
      render :new
    end
  end
  
  def process_enterprise_plan_request
    company = current_user.company
    contract = company.enterprise_contract
  
    if contract.present? && contract&.valid_flag
      redirect_to root_path, alert: "有効な契約が残されています"
    else
      company.apply_enterprise_plan!
      TicketMailer.enterprise_apply(current_user).deliver_now
      redirect_to root_path, notice: "後ほど弊社より再度ご連絡申し上げます。"
    end
  end
end
