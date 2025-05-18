class CompaniesController < ApplicationController
  def new
    @company = Company.new
    @company.users.build
  end

  def create
    # prefecture と address を組み合わせて address に設定
    full_address = "#{company_params[:prefecture]}#{company_params[:address]}"

    # address に組み合わせた値を設定して company を作成
    address = full_address
    domestic_flag = address.include?("海外") ? false : true

    @company = Company.new(company_params.merge(address: address, domestic_flag: domestic_flag))

    if @company.save
      # ユーザーをログインさせる
      sign_in @company.users.first

      redirect_to root_path, notice: "登録が完了しました"
    else
      render :new
    end
  end

  private

  def company_params
    params.require(:company).permit(
      :name, :phone_number, :address, :contract_plan, :prefecture,  # prefecture と address を許可
      users_attributes: [:full_name, :email, :password, :password_confirmation]
    )
  end
end
