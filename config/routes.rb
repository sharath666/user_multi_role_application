Rails.application.routes.draw do
  # Devise routes with overridden sessions controller
  devise_for :users, controllers: {
    sessions: 'users/sessions'
  }

  resources :vendors, only: [:index, :new, :create]


  # Custom login paths inside devise_scope
  devise_scope :user do
    get '/users/admin_sign_in', to: 'users/sessions#new', defaults: { role: 'admin' }, as: :admin_login
    get '/users/vendor_sign_in', to: 'users/sessions#new', defaults: { role: 'vendor' }, as: :vendor_login
  end

  # Optional root route
  root to: 'home#index'
end
