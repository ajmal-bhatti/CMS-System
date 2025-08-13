class CreateCourses < ActiveRecord::Migration[8.0]
  def change
    create_table :courses do |t|
      t.string :course_id
      t.string :title
      t.text :description
      t.string :semester

      t.timestamps
    end
  end
end
