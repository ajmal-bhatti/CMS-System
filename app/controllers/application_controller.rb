class ApplicationController < ActionController::Base
  # Permit the :role parameter for Devise sign up
  before_action :configure_permitted_parameters, if: :devise_controller?

  # Redirect users after sign in based on role
  def after_sign_in_path_for(resource)
    if resource.admin?
      admin_dashboard_path
    elsif resource.instructor?
      instructor_dashboard_path
    elsif resource.student?
      student_dashboard_path
    else
      root_path
    end
  end

  protected

  # Allow the role attribute for sign_up and account_update
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :role ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :role ]) # optional if you want users to edit their role
  end
end
