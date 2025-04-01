Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  scope "(:locale)", locale: /ja|en/ do
    root "computings#index"
    post "computings/index"
    get "computings/search", defaults: { format: :json }
    get "infos/privacy"
  end
end
