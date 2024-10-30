Rails.application.routes.draw do
  devise_for :admins, path: 'admins', controllers: {
    sessions: 'admins/sessions',
    registrations: 'admins/registrations'
  }

  devise_for :users, controllers: {
    sessions: 'users/sessions',
  }, only: [:sessions, :passwords]

  devise_scope :user do
    get 'admins/users/sign_up', to: 'admins/users#new', as: :new_user_registration
    post 'admins/users', to: 'admins/users#create', as: :user_registration
  end

  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  namespace :admins do
    resources :dashboards, only: [:index]
    resources :companies
  end

  root "homes#index"
  resources :dem_clients
  resources :dem_contracts
end
