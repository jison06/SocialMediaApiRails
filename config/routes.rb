Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      post "auth/register", to: "auth#register"
      post "auth/login", to: "auth#login"
      post "auth/logout", to: "auth#logout"
      get "auth/me", to: "auth#me"

      resources :users, only: %i[index show] do
        member do
          post "follow", to: "users#follow"
          get "followers", to: "users#followers"
          get "following", to: "users#following"
          delete "unfollow", to: "users#unfollow"
          post "block", to: "users#block"
          delete "unblock", to: "users#unblock"
        end
      end

      resources :posts
    end
  end

  # Defines the root path route ("/")
  # root "posts#index"
end
