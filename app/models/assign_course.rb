class AssignCourse < ApplicationRecord
  belongs_to :semester
  belongs_to :course, foreign_key: "course_id", primary_key: "course_id", optional: true
  belongs_to :instructor_info, foreign_key: "batch_number", primary_key: "batch_number", optional: true
  has_many :course_enrollments, foreign_key: "assign_course_id", dependent: :destroy
  validates :semester_id, presence: true
  has_many :results, through: :course_enrollments
  validates :course_id, presence: true
  validates :batch_number, presence: true
end
