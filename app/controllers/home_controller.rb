class HomeController < ApplicationController
  before_action :authenticate_user!

  def redirect_by_role
    case current_user.role
    when "admin"
      redirect_to admin_dashboard_path
    when "instructor"
      redirect_to instructor_dashboard_path
    when "student"
      redirect_to student_dashboard_path
    else
      sign_out current_user
      redirect_to unauthenticated_root_path
    end
  end
end
