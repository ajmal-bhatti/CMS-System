class ChangeCourseEnrollments < ActiveRecord::Migration[8.0]
   def change
    # Remove old fields
    remove_column :course_enrollments, :course_id, :integer
    remove_column :course_enrollments, :semester_id, :integer

    # Add new field
    add_column :course_enrollments, :assign_course_id, :integer, null: false

    # Add index for faster lookups
    add_index :course_enrollments, :assign_course_id

    # Add foreign key constraint
    add_foreign_key :course_enrollments, :assign_courses, column: :assign_course_id
  end
end
