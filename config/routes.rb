Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  if Rails.env.development?
    mount LetterOpenerWeb::Engine, at: "/letter_opener"
  end
  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  scope "(:locale)", locale: /ja|en/ do
    devise_for :users, controllers: {
      sessions: "users/sessions",
      confirmations: "users/confirmations",
      passwords: "users/passwords"
    }
    resources :companies, only: [ :new, :create ]
    resources :purchased_tickets, only: [ :new, :create, :index ]
    resources :used_tickets, only: [ :create ]
    root "computings#index"
    post "computings/index"
    get "computings/search", defaults: { format: :json }
    get "infos/privacy"
  end
end
