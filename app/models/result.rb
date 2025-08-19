class Result < ApplicationRecord
  validates :obtained_marks, presence: true, numericality: { only_integer: true }
  validates :total_marks, presence: true, numericality: { only_integer: true }
  validates :enrollment_id, presence: true, uniqueness: true
  belongs_to :course_enrollment, foreign_key: :enrollment_id
validate :obtained_marks_cannot_exceed_total

  private

  def obtained_marks_cannot_exceed_total
    if obtained_marks.present? && total_marks.present? && obtained_marks > total_marks
      errors.add(:obtained_marks, "cannot be greater than total marks")
    end
  end
end
