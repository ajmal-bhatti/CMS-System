class CreateAssignCourses < ActiveRecord::Migration[8.0]
  def change
    create_table :assign_courses do |t|
      t.string :course_id
      t.string :instructor_batch

      t.timestamps
    end
  end
end
