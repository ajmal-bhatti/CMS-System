class EnrollmentFetcherService
  def initialize(user)
    @user = user
  end

  def fetch_enrollments
    enrollments = @user.enrollments.includes(:course, :section).order("courses.name ASC")
    enrollments.map do |enrollment|
      {
        id: enrollment.id,
        course_name: enrollment.course.name,
        section_name: enrollment.section.name,
        status: enrollment.status
      }
    end
  end
end
