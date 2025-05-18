module AuthHelper
  def auth_links
    content_tag(:ul) do
      if user_signed_in?
        concat(logged_in_links)
      else
        concat(guest_links)
      end
    end
  end

  private

  def logged_in_links
    # ユーザーがログインしている場合のリンク
    links = []
    links << link_to(t("header.ticket_purchase", locale: params[:locale]), new_purchased_ticket_path) if @is_basic || @is_discussing
    links << link_to(t('devise.sessions.new.sign_out', locale: params[:locale]), destroy_user_session_path, data: { turbo_method: :delete })
    links.map { |link| content_tag(:li, link) }.join.html_safe
  end

  def guest_links
    # ユーザーがゲストの場合のリンク
    links = []
    links << link_to(t('devise.registrations.new.sign_up', locale: params[:locale]), new_company_path)
    links << link_to(t('devise.sessions.new.sign_in', locale: params[:locale]), "#", class: "btn btn-primary", data: { bs_toggle: "modal", bs_target: "#authModal" })
    links.map { |link| content_tag(:li, link) }.join.html_safe
  end
end
