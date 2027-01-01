Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")

  root "home#index"
  get "user", to: "home#user", as: "user"
  get "topfisher", to: "home#top_fisher", as: "top_fisher"

  scope :admin do
    get "/", to: "admin#index", as: "admin_root"

    post "add", to: "admin#add_custom_fish", as: "add_custom_fish"
    delete "remove/:custom_fish_id", to: "admin#remove_custom_fish", as: "remove_custom_fish"
    patch "setting/fishing/toggle", to: "admin#toggle_fishing", as: "toggle_fishing"

    resources :amount_trolls, :text_trolls, :rickroll_trolls, only: %i[create destroy]

    get "login", to: "login#login_form", as: "login"
    post "login", to: "login#login"
    delete "logout", to: "login#logout", as: "logout"
  end

  scope "api", defaults: { format: :text } do
    get "fish", to: "stream_elements#fish", as: "api_fish"
  end
end
