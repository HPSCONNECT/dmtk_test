class ApplicationController < ActionController::Base
  around_action :switch_locale
  helper_method :locale_json_en
  helper_method :locale_json_ja

  def switch_locale(&action)
    locale = params[:locale] || I18n.default_locale
    I18n.with_locale(locale, &action)
  end

  def locale_json_en
    I18n.locale = 'en'
    {
      js: I18n.t('javascripts')
    }.to_json
  end

  def locale_json_ja
    I18n.locale = 'ja'
    {
      js: I18n.t('javascripts')
    }.to_json
  end
end