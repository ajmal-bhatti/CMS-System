class ResultsController < ApplicationController
   layout :set_layout
  before_action :set_assign_course, only: [ :new, :create ]

  def new
    # Get all enrollments for this course
    @enrollments = CourseEnrollment.includes(:student_info).where(assign_course_id: @assign_course.id)

    # Fetch existing results for this course (map by enrollment_id for quick lookup)
    @existing_results = Result.where(enrollment_id: @enrollments.pluck(:id)).index_by(&:enrollment_id)
  end
def index
  @semesters = Semester.all
  @results = []


  if params[:semester_id].present?
    student_info = current_user.student_info

    @results = Result.joins(course_enrollment: :assign_course)
                     .where(course_enrollments: { student_info_id: student_info.id })
                     .where(assign_courses: { semester_id: params[:semester_id] })
                     .includes(course_enrollment: :assign_course)
  end
end


  def create
    params[:results].each do |enrollment_id, result_params|
      if result_params[:obtained_marks].to_i > result_params[:total_marks].to_i
        flash[:error] = "Obtained marks cannot exceed total marks for enrollment #{enrollment_id}."
        return redirect_to new_assign_course_result_path(@assign_course)
      end

      # 🔑 Find or initialize (if exists update, else create new)
      result = Result.find_or_initialize_by(enrollment_id: enrollment_id)

      result.assign_attributes(
        obtained_marks: result_params[:obtained_marks],
        total_marks: result_params[:total_marks]
      )

      if result.save
        flash[:success] = "Result for enrollment #{enrollment_id} saved successfully."
      else
        flash[:error] = "Error saving result for enrollment #{enrollment_id}: #{result.errors.full_messages.join(', ')}"
        return redirect_to new_assign_course_result_path(@assign_course)
      end
    end

    redirect_to assign_courses_path, notice: "Results uploaded successfully!"
  end

  private

  def set_assign_course
    @assign_course = AssignCourse.find(params[:assign_course_id])
  end
   def set_layout
    case action_name
    when "index"
      "student"
    when "new", "create"
      "instructor"
    else
      "application"
    end
  end
end
