class Admins::DashboardsController < ApplicationController  
  def index
    @admins = Admin.all
    @companies = Company.all
  end
end
  