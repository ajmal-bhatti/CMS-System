class StudentInfo < ApplicationRecord
  belongs_to :user
  accepts_nested_attributes_for :user
  validates :registration_no, presence: true, uniqueness: true
end
