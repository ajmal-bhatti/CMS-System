class CreateSemesters < ActiveRecord::Migration[8.0]
  def change
    create_table :semesters do |t|
      t.string :title, null: false
      t.date :start_date, null: false
      t.date :end_date, null: false

      t.timestamps
    end

    add_index :semesters, :title, unique: true
    add_index :semesters, :start_date, unique: true
    add_index :semesters, :end_date, unique: true
  end
end
