class Admins::CompaniesController < ApplicationController
  def new
    @company = Company.new
  end

  def create
    company = Company.new(company_params)
    if company.save!
      redirect_to admins_companies_path
    else
      render :new
    end
  end

  def index
    @companies = Company.all
  end

  def show
    @company = Company.find(params[:id])
    @users = User.where(company_id: @company.id).select(
      :login, :memo, :contact_name, :email, :dept, :phone
    )
  end

  private

  def company_params
    params.require(:company).permit(:name, :level, :function, :demo_flag, :company_code)
  end
end
  