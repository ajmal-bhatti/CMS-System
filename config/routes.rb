Rails.application.routes.draw do
  get "results/index"
  get "results/new"
  get "results/create"
  get "results/edit"
  get "results/update"

  get "template/defaults"
  resources :course_enrollments, only: [ :index, :new, :create, :edit, :update, :destroy ] do
    collection do
      get :get_courses_by_semester
    end
  end
   resources :fee_paids, only: [ :new, :create, :index ] do
    collection do
      post :search_student
    end
  end


  resources :fee_paids
  resources :course_enrollments do
  collection do
    get :get_courses_by_semester
  end
end


resources :assign_courses do
  resources :results
end


  resources :results, only: [ :create, :edit, :update, :index ]


  get "semesters/index"
  get "semesters/show"
  get "semesters/new"
  get "semesters/edit"
  get "assign_courses/index"
  get "assign_courses/new"
  get "assign_courses/create"
  resources :instructor_infos
  resources :student_infos
  resources :courses
  resources :semesters
  resources :assign_courses, only: [ :index, :new, :create ]
  devise_for :users, controllers: { registrations: "users/registrations" }

  devise_scope :user do
    # Unauthenticated users → login
    unauthenticated :user do
      root to: "devise/sessions#new", as: :unauthenticated_root
    end

    # Authenticated users → role-based dashboard
    authenticated :user do
      root to: redirect("/role_redirect"), as: :authenticated_root
    end
  end

  # Role-based dashboards
  namespace :admin do
  get "dashboard", to: "dashboard#index"
  post "dashboard", to: "dashboard#create"  # POST /admin/dashboard
end



  namespace :instructor do
    get "dashboard", to: "dashboard#index"
  end

  namespace :student do
    get "dashboard", to: "dashboard#index"
  end

  # Temporary route to handle role redirection
  get "/role_redirect", to: redirect { |params, request|
    user = request.env["warden"].user
    case user.role
    when "admin"
      "/admin/dashboard"
    when "instructor"
      "/instructor/dashboard"
    else
      "/student/dashboard"
    end
  }
end
