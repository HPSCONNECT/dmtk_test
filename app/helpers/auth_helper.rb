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
    links << link_to("チケット購入", new_purchased_ticket_path) if current_user.company.basic?
    links << link_to("ログアウト", destroy_user_session_path, data: { turbo_method: :delete })
    links.map { |link| content_tag(:li, link) }.join.html_safe
  end

  def guest_links
    # ユーザーがゲストの場合のリンク
    links = []
    links << link_to("会員登録", new_company_path)
    links << link_to("ログイン", "#", class: "btn btn-primary", data: { bs_toggle: "modal", bs_target: "#authModal" })
    links.map { |link| content_tag(:li, link) }.join.html_safe
  end
end
