class Admins::SessionsController < Devise::SessionsController
  # DELETE /resource/sign_out
  # def destroy
  #   super
  # end

  def after_sign_in_path_for(resource)
    admins_dashboards_path
  end

  def after_sign_out_path_for(resource)
    new_admin_session_path
  end
end
  