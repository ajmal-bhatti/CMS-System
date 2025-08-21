class AssignCoursesController < ApplicationController
     layout :set_layout


  def index
    instructor = InstructorInfo.find_by(user_id: current_user.id)

    @semesters = Semester.all
    @selected_semester = params[:semester_id]

    if instructor
      if @selected_semester.present?
        @assign_courses = AssignCourse.where(
          batch_number: instructor.batch_number,
          semester_id: @selected_semester
        )
      else
        @assign_courses = []
      end
    else
      @assign_courses = []
      flash[:alert] = "No instructor record found for current user."
    end
  end

  def new
    @assign_course = AssignCourse.new
    @courses = Course.all
    @instructors = InstructorInfo.all
     @semesters = Semester.all
      authorize @assign_course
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
  def set_layout
    case action_name
    when "index"
      "instructor"
    when "new", "create"
      "admin"
    else
      "application"
    end
  end
end
