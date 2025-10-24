Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "listings#index"

  resources :users, only: %i[index new create]
  resource :session, only: %i[new create destroy]

  resources :listings do
    resources :conversations, only: :create
    member do
      post :complete
    end
  end

  resources :conversations, only: %i[index show] do
    resources :messages, only: :create
  end

  resources :deals, only: :show do
    resources :ratings, only: %i[edit update]
  end
end
