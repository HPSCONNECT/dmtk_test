class Users::SessionsController < Devise::SessionsController
  def create
    user = User.find_by(email: params[:user][:email])

    if user && user.valid_password?(params[:user][:password])
      if user.confirmed?
        sign_in(:user, user)
        flash[:notice] = t('devise.sessions.signed_in', locale: params[:locale])
        redirect_to root_path
      else
        flash[:alert] = t('devise.confirmations.signed_up_but_unconfirmed', locale: params[:locale])
        redirect_to root_path
      end
    else
      flash[:alert] = t('devise.failure.simple_failed', locale: params[:locale])
      redirect_to root_path
    end
  end
end
