class RenameInstructorBatchToBatchNumberInAssignCourses < ActiveRecord::Migration[8.0]
  def change
    rename_column :assign_courses, :instructor_batch, :batch_number
  end
end
