class Semester < ApplicationRecord
  has_many :fee_paids
  has_many :courses
  validates :title, presence: true, uniqueness: true
  validates :start_date, presence: true, uniqueness: true
  validates :end_date, presence: true, uniqueness: true

  validate :end_after_start

  private

  def end_after_start
    if end_date && start_date && end_date <= start_date
      errors.add(:end_date, "must be after the start date")
    end
  end
end
