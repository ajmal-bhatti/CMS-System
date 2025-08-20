# app/services/course_fetcher_service.rb
class CourseFetcherService
  def initialize(semester_id)
    @semester_id = semester_id
  end

  def fetch_courses
    AssignCourse.includes(:course, :instructor_info)
                .where(semester_id: @semester_id)
                .map do |ac|
       {
    id: ac.id,
    course_title: Course.find_by(id: ac.course_id)&.title || "N/A", # ✅ safe + no extra queries
    instructor_name: "#{ac.instructor_info&.first_name} #{ac.instructor_info&.last_name}".strip.presence || "N/A"
  }
    end
  end
end
