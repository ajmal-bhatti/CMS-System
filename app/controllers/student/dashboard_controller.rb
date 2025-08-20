class Student::DashboardController < ApplicationController
  before_action :check_student

  def index
  end

  private
  def check_student
    redirect_to root_path, alert: "Not authorized" unless current_user.role == "student"
  end
end
