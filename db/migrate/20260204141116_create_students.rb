class CreateStudents < ActiveRecord::Migration[8.1]
  def change
    create_table :students do |t|
      t.string :name
      t.string :roll_no
      t.string :email
      t.string :department
      t.integer :year

      t.timestamps
    end
  end
end
