class ApplicationController < ActionController::Base
  around_action :switch_locale
  helper_method :locale_json_en
  helper_method :locale_json_ja
  before_action :set_ip, :set_locale, :is_production

  def is_production
    @is_production = ENV["RAILS_ENV"] == "production"
  end

  def set_ip
    @guest_ip = request.remote_ip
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
