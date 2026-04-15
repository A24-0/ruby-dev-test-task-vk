Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :students, only: [ :create ], path: "/students"
  delete "/students/:user_id", to: "students#destroy"

  get "/schools/:school_id/classes", to: "school_classes#index"
  get "/schools/:school_id/classes/:class_id/students", to: "school_class_students#index"
end
