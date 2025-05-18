# app/controllers/users/confirmations_controller.rb
class Users::ConfirmationsController < Devise::ConfirmationsController
  def new
    super
  end

  # POST /users/confirmation
  def create
    self.resource = resource_class.send_confirmation_instructions(resource_params)

    if successfully_sent?(resource)
      flash[:notice] = t('devise.confirmations.send_paranoid_instructions', locale: params[:locale])
      redirect_to new_session_path(resource_name)
    else
      flash.now[:alert] = resource.errors.full_messages.join("<br>").html_safe
      render :new, status: :unprocessable_entity
    end
  end

  protected

  def after_confirmation_path_for(resource_name, resource)
    root_path
  end
end
