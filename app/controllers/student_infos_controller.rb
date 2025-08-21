class StudentInfosController < ApplicationController
   layout "admin"
  before_action :set_user

  def new
    @student_info = StudentInfo.new
  end

  def create
    @student_info = @user.build_student_info(student_info_params)

    if @student_info.save
      flash[:success] = "Student info saved successfully!"
      redirect_to admin_dashboard_path
    else
      flash.now[:alert] = "Failed to save student info: #{@student_info.errors.full_messages.join(', ')}"
      render :new, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.find_by(id: params[:user_id])
    unless @user
      flash[:alert] = "User not found."
      redirect_to admin_dashboard_path
    end
  end

  def student_info_params
    params.require(:student_info).permit(:first_name, :last_name, :phone, :address, :semester, :registration_no)
  end
end
