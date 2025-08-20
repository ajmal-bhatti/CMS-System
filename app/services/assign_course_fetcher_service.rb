class AssignCourseFetcherService
  def initialize(assign_course_id, semester_id)
      @assign_course_id = assign_course_id
      @semester_id = semester_id
    end
  def fetch_assign_course
    assign_course = AssignCourse.includes(:course, :instructor_info)
                                 .find_by(id: @assign_course_id, semester_id: @semester_id)

    return nil unless assign_course

    {
      id: assign_course.id,
      course_title: assign_course.course&.title || "N/A",
      instructor_name: "#{assign_course.instructor_info&.first_name} #{assign_course.instructor_info&.last_name}".strip.presence || "N/A",
      batch_number: assign_course.batch_number
    }
  end
  def fetch_assign_courses_by_semester
    assign_courses = AssignCourse.includes(:course, :instructor_info)
                                 .where(semester_id: @semester_id)

    assign_courses.map do |ac|
      {
        id: ac.id,
        course_title: ac.course&.title || "N/A",
        instructor_name: "#{ac.instructor_info&.first_name} #{ac.instructor_info&.last_name}".strip.presence || "N/A",
        batch_number: ac.batch_number
      }
    end
  end
  def fetch_assign_courses_by_batch_number(batch_number)
    assign_courses = AssignCourse.includes(:course, :instructor_info)
                                 .where(batch_number: batch_number)

    assign_courses.map do |ac|
      {
        id: ac.id,
        course_title: ac.course&.title || "N/A",
        instructor_name: "#{ac.instructor_info&.first_name} #{ac.instructor_info&.last_name}".strip.presence || "N/A",
        batch_number: ac.batch_number
      }
    end
  end
  def fetch_assign_courses_by_instructor(instructor_id)
    assign_courses = AssignCourse.includes(:course, :instructor_info)
                                 .where(instructor_info_id: instructor_id)

    assign_courses.map do |ac|
      {
        id: ac.id,
        course_title: ac.course&.title || "N/A",
        instructor_name: "#{ac.instructor_info&.first_name} #{ac.instructor_info&.last_name}".strip.presence || "N/A",
        batch_number: ac.batch_number
      }
    end
  end
end
