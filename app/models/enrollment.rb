class Enrollment < ApplicationRecord
  belongs_to :student_info
  belongs_to :assign_course
  validates :student_info_id, presence: true
  validates :semester_id, presence: true

  # Additional validations or methods can be added here if needed
end
