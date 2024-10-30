class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :authenticate_user!, unless: :admin_namespace?
  before_action :authenticate_admin!, if: :admin_namespace?

  private

  def admin_namespace?
    params[:controller].start_with?('admins/')
  end
end
