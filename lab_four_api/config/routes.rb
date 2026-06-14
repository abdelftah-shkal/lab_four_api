Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :users do
        resources :posts, only: %i[index create]
      end
      resources :posts, only: %i[index show update destroy]
    end
  end
end
