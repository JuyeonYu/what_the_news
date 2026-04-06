Rails.application.routes.draw do
  # Authentication
  resource :session, only: %i[new create destroy]
  resource :registration, only: %i[new create]

  # Main resources
  root "dashboard#show"

  resources :keywords, except: :show do
    member do
      patch :toggle
    end
  end

  resources :news_sources, except: :show do
    member do
      patch :toggle
    end
  end

  resources :articles, only: %i[index show]

  resources :alerts, except: :show do
    member do
      patch :toggle
    end
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
