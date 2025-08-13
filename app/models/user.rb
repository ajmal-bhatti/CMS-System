class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
has_one :student_info, dependent: :destroy
has_one :instructor_info, dependent: :destroy

  accepts_nested_attributes_for :student_info
  accepts_nested_attributes_for :instructor_info
  ROLES = %w[admin instructor student]
   validates :role, presence: true, inclusion: { in: ROLES }
  def admin?
    role == "admin"
  end

  def instructor?
    role == "instructor"
  end

  def student?
    role == "student"
  end
end
