Rails.application.routes.draw do
  namespace :api do
    get "health", to: "health#show"
    resources :scores, only: %i[index create]
  end
end
