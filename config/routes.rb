Rails.application.routes.draw do
  devise_for :users
  resources :users, only: [ :show ]
  resources :events do
    resources :attendances
  end

  root "events#index"
end
