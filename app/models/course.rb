class Course < ApplicationRecord
  validates :course_id, presence: true, uniqueness: true
  validates :title, presence: true
  validates :semester, presence: true
  has_many :assign_courses, foreign_key: "course_id", dependent: :destroy
  has_many :course_enrollments, through: :assign_courses
  has_many :results, through: :course_enrollments
end
