class CompaniesController < ApplicationController
  def new
    company_data = flash[:form_data] || {}
    @company = Company.new(company_data)
    @company.users.build if @company.users.empty?
  
    @errors_data = flash[:errors_data] || {}
  end

  def create
    ActiveRecord::Base.transaction do
      full_address = "#{company_params[:prefecture]}#{company_params[:address]}"
      address = full_address
      domestic_flag = address.include?("海外") ? false : true

      @company = Company.new(company_params.merge(address: address, domestic_flag: domestic_flag))

      if @company.valid?
        @company.save
        redirect_to root_path, notice: "登録が完了しました。ご登録のメールボックスをご確認ください。"
      else
        errors_hash = @company.errors.messages.transform_keys(&:to_s)
        (errors_hash["address"] ||= []) << "入力してください" if company_params[:address].blank?
        flash[:error] = "登録内容を再度ご確認ください"
        flash[:errors_data] = errors_hash
        flash[:form_data] = company_params.to_h
        redirect_to new_company_path(locale: params[:locale])
      end
    end
  end


  private

  def company_params
    params.require(:company).permit(
      :name, :phone_number, :address, :contract_plan, :prefecture,
      users_attributes: [ :full_name, :email, :password, :password_confirmation ]
    )
  end
end
