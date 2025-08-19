class CreateResults < ActiveRecord::Migration[8.0]
  def change
    create_table :results do |t|
      t.integer :enrollment_id
      t.integer :obtained_marks
      t.integer :total_marks

      t.timestamps
    end
  end
end
