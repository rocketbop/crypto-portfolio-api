Rails.application.routes.draw do
  devise_for :users

  root "portfolios#show"

  namespace :api do
    namespace :v1 do
      post "sessions", to: "sessions#create"
      resources :assets, only: [ :show, :create, :update, :destroy ]
    end
  end
end
