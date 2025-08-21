class CoursesController < ApplicationController
   layout "admin"

  before_action :set_course, only: [ :show, :edit, :update, :destroy ]

  def index
    @courses = Course.all
  end

  def show
  end

  def new
    @course = Course.new
    authorize @course
  end

  def create
    @course = Course.new(course_params)
    if @course.save
      flash[:success] = "Course created successfully."
      redirect_to admin_dashboard_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @course.update(course_params)
      flash[:success] = "Course updated successfully."
      redirect_to @course
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @course.destroy
    flash[:success] = "Course deleted successfully."
    redirect_to courses_url
  end

  private

  def set_course
    @course = Course.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:course_id, :title, :description, :semester)
  end
end
