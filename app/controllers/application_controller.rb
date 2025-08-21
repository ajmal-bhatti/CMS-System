class ApplicationController < ActionController::Base
  include Pundit::Authorization
  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized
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

   private

  def user_not_authorized(exception)
    policy_name = exception.policy.class.to_s.underscore

    flash[:alert] = "🚫 Access denied! You are not authorized to perform this action."
   if current_user.role == "instructor"
    redirect_to instructor_dashboard_path
  
   elsif
     current_user.role == "student"
    redirect_to student_dashboard_path
  elsif
    current_user.role == "admin"
    redirect_to admin_dashboard_path 
   end
  end
end
