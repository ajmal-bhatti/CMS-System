class AssignCoursesController < ApplicationController
   layout "admin"
   layout "instructor", only: [ :index ]
  def index
  instructor = InstructorInfo.find_by(user_id: current_user.id)

  if instructor

    @assign_courses = AssignCourse.where(batch_number: instructor.batch_number)
  else

    @assign_courses = AssignCourse.none
    flash[:alert] = "No instructor record found for current user."
  end
end
  def new
    @assign_course = AssignCourse.new
    @courses = Course.all
    @instructors = InstructorInfo.all
     @semesters = Semester.all
  end

  def create
    if AssignCourse.exists?(course_id: params[:assign_course][:course_id], batch_number: params[:assign_course][:batch_number], semester_id: params[:assign_course][:semester_id])
      flash[:alert] = "This course is already assigned for the selected semester and batch."
      redirect_to new_assign_course_path and return
    else
    @assign_course = AssignCourse.new(assign_course_params)

    if @assign_course.save
      flash[:success] = "Course assigned successfully."
      redirect_to admin_dashboard_path
    else
      @courses = Course.all
      @instructors = InstructorInfo.all
       @semesters = Semester.all
      render :new, status: :unprocessable_entity
    end
    end
  end

  private

  def assign_course_params
    params.require(:assign_course).permit(:course_id, :batch_number, :semester_id)
  end
end
