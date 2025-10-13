Rails.application.routes.draw do
  devise_for :users
  
  
  root "home#index"
  
 
  get "search", to: "buildings#search"
  resources :buildings, only: [:new, :create] do
    resources :leads, only: [:new, :create]
  end
  

  resources :leads, only: [:show] do
    resources :bookings, only: [:new, :create]
  end
  
  
  resources :bookings, only: [:show, :update]
  
  
  namespace :admin do
    root "dashboard#index"
    
    resources :buildings, only: [:index, :show, :new, :create, :edit, :update, :destroy] do
      member do
        patch :enable
        patch :disable
      end
    end
    
    resources :leads, only: [:index, :show, :update] do
      member do
        patch :convert_to_customer
      end
      resources :leadlogs, only: [:create]
    end
  end
  
  
  get "up" => "rails/health#show", as: :rails_health_check
end
