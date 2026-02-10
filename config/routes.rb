Rails.application.routes.draw do
  devise_for :users
  resources :users, only: [ :show ]
  resources :events do
    resources :attendances, only: [ :create ]
    resources :invitations, only: [ :create ]
  end

  root "events#index"
end
