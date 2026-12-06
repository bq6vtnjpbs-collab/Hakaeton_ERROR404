Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  # Авторизация
  get "/login", to: "sessions#new", as: :login
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy", as: :logout

  # Валидатор
  get "/validator", to: "validators#show"
  get "/validator/documents/:id", to: "validators#document"
  post "/validator/documents/:id/review", to: "validators#review"

  # Рецензент
  get "/reviewer", to: "reviewers#show"
  get "/reviewer/events/new", to: "events#new"
  post "/reviewer/events", to: "events#create"

  # Организатор
  get "/:login/orders", to: "organizers#index"
  get "/:login/orders/new", to: "organizers#new"
  post "/:login/orders", to: "organizers#create"

  # Документы студента
  get "/:login/documents", to: "documents#index"
  get "/:login/documents/new", to: "documents#new"
  post "/:login/documents", to: "documents#create"
  get "/:login/documents/:id", to: "documents#show"

  root "sessions#new"
end