class Users::PasswordsController < Devise::PasswordsController
  def create
    self.resource = resource_class.send_reset_password_instructions(resource_params)

    if successfully_sent?(resource)
      flash[:notice] = t('devise.passwords.send_paranoid_instructions', locale: params[:locale])
      respond_with({}, location: after_sending_reset_password_instructions_path_for(resource_name))
    else
      flash.now[:alert] = resource.errors.full_messages.join("<br>").html_safe
      respond_with(resource) do |format|
        format.html { render :new, status: :unprocessable_entity }  # 失敗時は new ページを再表示
      end
    end
  end

  protected

  def after_sending_reset_password_instructions_path_for(resource_name)
    root_path
  end
end
