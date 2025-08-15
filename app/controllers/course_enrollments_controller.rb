class CourseEnrollmentsController < ApplicationController
  layout "student"  # or another layout

  def index
    @enrollments = Enrollment.includes(:student_info, :course, :semester).all
  end

  def new
    @enrollment = CourseEnrollment.new
    @students = StudentInfo.all
    @courses = Course.all
    @semesters = Semester.all
  end

  def create
    @enrollment = Enrollment.new(enrollment_params)
    if @enrollment.save
      flash[:success] = "Student enrolled successfully."
      redirect_to enrollments_path
    else
      @students = StudentInfo.all
      @courses = Course.all
      @semesters = Semester.all
      flash.now[:alert] = @enrollment.errors.full_messages.join(", ")
      render :new, status: :unprocessable_entity
    end
  end

  private

  def enrollment_params
    params.require(:enrollment).permit(:student_info_id, :course_id, :semester_id)
  end
end
