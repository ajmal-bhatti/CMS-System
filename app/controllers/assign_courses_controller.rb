class AssignCoursesController < ApplicationController
  def index
    @assign_courses = AssignCourse.all
  end

  def new
    @assign_course = AssignCourse.new
    @courses = Course.all
    @instructors = InstructorInfo.all
  end

  def create
    @assign_course = AssignCourse.new(assign_course_params)

    if @assign_course.save
      redirect_to assign_courses_path, notice: "Course assigned successfully."
    else
      @courses = Course.all
      @instructors = InstructorInfo.all
      render :new, status: :unprocessable_entity
    end
  end

  private

  def assign_course_params
    params.require(:assign_course).permit(:course_id, :batch_number)
  end
end
