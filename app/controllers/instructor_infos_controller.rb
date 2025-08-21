class InstructorInfosController < ApplicationController
   layout "admin"
  before_action :set_user

  def new
    @instructor_info = InstructorInfo.new
  end

  def create
    @instructor_info = @user.build_instructor_info(instructor_info_params)

    if @instructor_info.save
      flash[:success] = "Instructor info saved successfully!"
      redirect_to admin_dashboard_path
    else
      flash.now[:alert] = "Failed to save instructor info: #{@instructor_info.errors.full_messages.join(', ')}"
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

  def instructor_info_params
    params.require(:instructor_info).permit(:first_name, :last_name, :phone, :address, :department, :batch_number)
  end
end
