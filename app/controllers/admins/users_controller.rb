# frozen_string_literal: true

class Admins::UsersController < ApplicationController  
    def new
      @user = User.new
      @company = Company.find(params[:company_id])
      @login = @company.company_code + @company.users.length.to_s.rjust(5, '0')
    end
  
    def create
      @user = User.new(user_registration_params)
      if @user.save!
        redirect_to admins_company_path(id: user_registration_params[:company_id])
      else
        render :new
      end
    end

    def user_registration_params
      params.require(:user).permit(:company_id,
        :contact_name,
        :dept,
        :phone,
        :demo_flag,
        :memo,
        :email, 
        :password, 
        :password_confirmation,
        :login)
    end
  end
  