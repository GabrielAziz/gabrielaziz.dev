Rails.application.routes.draw do
  # Health check (public)
  get "healthcheck" => "rails/health#show", as: :rails_health_check

  # Authentication routes (public: signup & login | protected: logout)
  namespace :auth do
    post   "signup",  to: "registrations#create"
    post   "login",   to: "sessions#create"
    delete "logout",  to: "sessions#destroy"
  end

  # Test-only admin route to exercise ensure_administrator in request specs
  if Rails.env.test?
    get "test_admin_only" => "test_admin#index", as: :test_admin_only
  end
end
