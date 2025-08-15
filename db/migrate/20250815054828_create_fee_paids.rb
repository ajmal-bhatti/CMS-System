class CreateFeePaids < ActiveRecord::Migration[8.0]
  def change
    create_table :fee_paids do |t|
      t.references :semester, null: false, foreign_key: true
      t.string :registration_number

      t.timestamps
    end
  end
end
