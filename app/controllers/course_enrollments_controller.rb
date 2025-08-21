class CourseEnrollmentsController < ApplicationController
  layout "student"
  before_action :authenticate_user!

  def index
    if current_user.student_info.nil?
      redirect_to student_dashboard_path, alert: "Please complete your profile first."
      return
    end

    @semesters = Semester.all
    @selected_semester_id = params[:semester_id]

    if @selected_semester_id.present?
      @enrollments = CourseEnrollment
                       .includes(assign_course: [ :course, :semester, :instructor_info ])
                       .where(student_info_id: current_user.student_info.id,
                              assign_courses: { semester_id: @selected_semester_id })

    else
      @enrollments = []
    end
  end

  def new
    @semesters = Semester.all
    @enrollment = CourseEnrollment.new
    @course_enrollment = CourseEnrollment.new
    authorize @course_enrollment
  end

  def get_courses_by_semester
   courses_data = CourseFetcherService.new(params[:semester_id]).fetch_courses
  render json: courses_data
  end

  def create
    student_info = current_user.student_info
    if student_info.nil?
      flash[:alert] = "Please complete your profile before enrolling in courses."
      redirect_to edit_student_info_path and return
    end

    assign_course = AssignCourse.find_by(id: enrollment_params[:assign_course_id])
    unless assign_course
      flash[:alert] = "Invalid course selection."
      redirect_to new_course_enrollment_path and return

    end

    fee_record = FeePaid.find_by(
      registration_number: student_info.registration_no,
      semester_id: assign_course.semester_id
    )

    unless fee_record
      flash[:alert] = "You must pay the fee for the selected semester before enrolling in courses."
      redirect_to new_course_enrollment_path and  return
    end

    @enrollment = CourseEnrollment.new(enrollment_params.merge(student_info_id: student_info.id))

    if @enrollment.save
      flash[:success] = "Course registered successfully."
      redirect_to course_enrollments_path(semester_id: assign_course.semester_id)
                  
    else
      @semesters = Semester.all
      flash.now[:alert] = @enrollment.errors.full_messages.to_sentence
      render :new, status: :unprocessable_content # fixed deprecation warning
    end
  end

  def destroy
    enrollment = CourseEnrollment.find(params[:id])
    if enrollment.student_info_id == current_user.student_info.id
      semester_id = enrollment.assign_course&.semester_id
      enrollment.destroy
      flash[:success] = "Course unregistered successfully."
      redirect_to course_enrollments_path(semester_id: semester_id)
                  
    else
      redirect_to course_enrollments_path, alert: "You are not authorized to unregister this course."
    end
  end
  @courses = Course.all.index_by(&:id)
  private

  def enrollment_params
    params.require(:course_enrollment).permit(:assign_course_id)
  end
end
