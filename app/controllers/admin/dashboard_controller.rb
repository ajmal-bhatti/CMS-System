class Admin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin!
  layout "admin"
def index
  @section = params[:section]
end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to admin_dashboard_path, notice: "Student created successfully!"
    else
      @section = "add_user"
      render "admin/dashboard/index", status: :unprocessable_entity
    end
  end

  private

  def authorize_admin!
    redirect_to root_path, alert: "Access denied." unless current_user&.admin?
  end

  def user_params
    params.require(:user).permit(
      :email, :password, :password_confirmation, :role,
      student_info_attributes: [ :first_name, :last_name, :phone, :address, :semester, :registration_no ]
    )
  end
end
