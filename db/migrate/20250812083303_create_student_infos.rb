class CreateStudentInfos < ActiveRecord::Migration[8.0]
  def change
    create_table :student_infos do |t|
      t.references :user, null: false, foreign_key: true
      t.string :first_name
      t.string :last_name
      t.string :phone
      t.string :address
      t.string :semester
      t.string :registration_no

      t.timestamps
    end
  end
end
