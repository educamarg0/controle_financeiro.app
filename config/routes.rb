Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post 'users', to: 'users#create'
      post 'login', to: 'auth#login'
      get  'health', to: 'health#index'
  
      resources :expenses, only: [:index, :create]
      resources :incomes,  only: [:index, :create]
      resources :categories, only: [:index, :create]
  
      get 'summary', to: 'summary#index'
    end
  end
end  