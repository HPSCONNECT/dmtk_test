class ApplicationController < ActionController::Base
  around_action :switch_locale
  helper_method :locale_json_en
  helper_method :locale_json_ja
  before_action :ensure_locale_in_url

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

  private

  # Localeのデフォルトを設定。
  def ensure_locale_in_url
    return if params[:action] == "search"
    allowed_locales = %w[ja en]
    locale = params[:locale]
  
    unless allowed_locales.include?(locale)
      redirect_to url_for(params.to_unsafe_h.merge(locale: 'en')), status: :found
    end
  end
end
