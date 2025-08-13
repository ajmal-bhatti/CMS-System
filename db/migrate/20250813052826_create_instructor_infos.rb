class CreateInstructorInfos < ActiveRecord::Migration[8.0]
  def change
    create_table :instructor_infos do |t|
      t.string :first_name
      t.string :last_name
      t.string :phone
      t.string :address
      t.string :department
      t.string :batch_number
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
    add_index :instructor_infos, :batch_number, unique: true
  end
end
