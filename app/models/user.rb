class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
has_one :student_info, dependent: :destroy
  accepts_nested_attributes_for :student_info
  ROLES = %w[admin instructor student]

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
