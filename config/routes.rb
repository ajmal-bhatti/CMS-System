Rails.application.routes.draw do
  get "course_enrollments/index"
  get "course_enrollments/new"
  get "course_enrollments/create"
  get "course_enrollments/show"
  get "course_enrollments/edit"
  get "course_enrollments/update"
  get "course_enrollments/destroy"
  get "template/defaults"
   resources :fee_paids, only: [ :new, :create, :index ] do
    collection do
      post :search_student
    end
  end


  resources :fee_paids
  resources :course_enrollments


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
