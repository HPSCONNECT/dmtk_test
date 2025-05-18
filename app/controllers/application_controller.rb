class ApplicationController < ActionController::Base
  around_action :switch_locale
  helper_method :locale_json_en
  helper_method :locale_json_ja
  before_action :set_ip, :set_locale, :is_production, :set_contract_plan, :set_ticket_left_over, :set_enterprise_contract

  def is_production
    @is_production = ENV["RAILS_ENV"] == "production"
  end

  def set_ip
    @guest_ip = request.remote_ip
  end

  def set_contract_plan
    if params[:controller] == "users/sessions" && params[:action] == "create"
      @is_basic, @is_enterprise, @is_discussing = false, false, false
    else
      @is_basic = user_signed_in? ? current_user&.company&.contract_plan_basic? : false
      @is_enterprise = user_signed_in? ? current_user&.company&.contract_plan_enterprise? : false
      @is_discussing = user_signed_in? ? current_user&.company&.contract_plan_discussing? : false
    end
  end

  def set_enterprise_contract
    if params[:controller] == "users/sessions" && params[:action] == "create"
      @valid_contract_present = false
      return
    end
    @valid_contract_present = current_user&.company&.enterprise_contract&.valid_flag
    @valid_ips = current_user&.company&.enterprise_contract&.opened_ips&.pluck(:ip_address)
  end

  def set_ticket_left_over
    if params[:controller] == "users/sessions" && params[:action] == "create"
      @left_over = 0
      return
    end

    company = current_user&.company
    if company.blank?
      @left_over = 0
      return
    end

    total_purchased = company.purchased_tickets.sum(:ticket_count)

    if total_purchased.zero?
      @left_over = 0
    else
      total_used = company.used_tickets.count
      @left_over = [ total_purchased - total_used, 0 ].max
    end
  end

  def switch_locale(&action)
    locale = params[:locale] || I18n.default_locale
    I18n.with_locale(locale, &action)
  end

  def locale_json_en
    I18n.locale = "en"
    {
      js: I18n.t("javascripts")
    }.to_json
  end

  def locale_json_ja
    I18n.locale = "ja"
    {
      js: I18n.t("javascripts")
    }.to_json
  end

  def default_url_options
    { locale: I18n.locale.presence || :en }
  end

  private

  # Localeのデフォルトを設定。
  def set_locale
    I18n.locale = params[:locale].presence || :en
  end
end
