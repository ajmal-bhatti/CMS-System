class CourseEnrollment < ApplicationRecord
  belongs_to :student_info
  belongs_to :course
  belongs_to :semester
    validates :student_info_id, uniqueness: { scope: [ :course_id, :semester_id ], message: "is already enrolled in this course for the selected semester" }
end
