Rails.application.routes.draw do
  devise_for :users

  namespace :admin do
    resources :users, only: %i[index update]
  end

   resources :books do
    resources :copies do
      resources :loans, only: [:new, :create, :index]
    end
  end

  resources :loans, only: [:index, :show]

  authenticated :user do
    root to: "home#index", as: :authenticated_root
  end

  unauthenticated do
    devise_scope :user do
      root to: "devise/sessions#new", as: :unauthenticated_root
    end
  end
  
  get "up" => "rails/health#show", as: :rails_health_check
  
end
