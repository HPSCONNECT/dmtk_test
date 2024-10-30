class DemClientsController < ApplicationController
  def new
    @clients = DemClient.where(company_id: current_user.company_id).order(:inumber)
    @client = DemClient.new
  end

  def create
    @client = DemClient.new(dem_client_params)
    if @client.save!
      redirect_to new_dem_client_path
    else
      render :new
    end
  end

  def destroy
    client = DemClient.find(params[:id])
    if client.destroy!
      redirect_to new_dem_client_path
    else
      render :new
    end
  end

  def show
    @client = DemClient.find(params[:id])
    @contracts = @client.dem_contracts.select(:carrier_code, :container, :inumber, :free_time, :calculate)
  end
 
  private

  def dem_client_params
    params.require(:dem_client).permit(:name, :inumber).merge(
      company_id: current_user.company_id,
      publish_flag: true
    )
  end
end