class AddSemesterIdToAssignCourses < ActiveRecord::Migration[8.0]
  def change
    add_column :assign_courses, :semester_id, :integer
  end
end
