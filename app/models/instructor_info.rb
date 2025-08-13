class InstructorInfo < ApplicationRecord
   belongs_to :user

  validates :batch_number, presence: true, uniqueness: true
end
