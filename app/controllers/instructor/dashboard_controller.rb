class Instructor::DashboardController < ApplicationController
   before_action :check_instructor

  def index
  end

  private
  def check_instructor
    redirect_to root_path, alert: "Not authorized" unless current_user.role == "instructor"
  end
end
