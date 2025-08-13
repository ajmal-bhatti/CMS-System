class Course < ApplicationRecord
  validates :course_id, presence: true, uniqueness: true
  validates :title, presence: true
  validates :semester, presence: true
end
