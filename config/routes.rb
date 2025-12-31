Rails.application.routes.draw do
  devise_for :users

  root to: "pages#home"

  resources :items do
    resources :bookings, only: [:create]
    resources :reviews, only: [:create]
  end

  # User dashboard
  get '/dashboard', to: 'pages#dashboard', as: :dashboard
end
