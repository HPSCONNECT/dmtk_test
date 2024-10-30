class HomesController < ApplicationController
  def index
    @clients = DemClient.where(company_id: current_user.company_id)
  end
end