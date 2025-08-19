class CourseEnrollment < ApplicationRecord
belongs_to :student_info
  belongs_to :assign_course

  validates :student_info_id, presence: true
  validates :assign_course_id, presence: true
end
