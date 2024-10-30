class DemContractsController < ApplicationController
  def new
    @contract = DemContract.new
    @client = DemClient.find(params[:client_id])
    @contracts = DemContract.joins(:dem_client).left_joins(:dem_condition).where(dem_client_id: @client.id)
    .select(:is_condition, :container, :carrier_code, :free_time, :calculate, 'dem_contracts.id','dem_clients.name AS client_name').order(:inumber)
    headers = ["carrier_code", "container", "free_time", "calculate"]
    terms = @contracts.pluck("dem_conditions.term").uniq.reject(&:nil?) 
    @headers = terms.present? ? headers + terms : headers
  end

  def create
    @contract = DemContract.new(dem_contract_params)
    @contract.is_condition = dem_contract_params[:dem_conditions_attributes].present?
    if @contract.save!
      redirect_to new_dem_client_path
    else
      render :new
    end
  end

  def destroy
    # client = DemClient.find(params[:id])
    # if client.destroy!
    #   redirect_to new_dem_client_path
    # else
    #   render :new
    # end
  end

  # def show
  #   @client = DemClient.find(params[:id])
  #   @contracts = @client.dem_contracts.select(:carrier_code, :container, :inumber, :free_time, :calculate)
  # end
 
  private

  def dem_contract_params
    params.require(:dem_contract).permit(:carrier_code, :container, :inumber, :free_time, :calculate, :dem_client_id,
      dem_conditions_attributes: [:id, :term, :option, :_destroy])
  end
end