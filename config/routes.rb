Rails.application.routes.draw do
  devise_for :users
  root "homes#index"
  get "mypage", to: "users#show", as: :mypage
end