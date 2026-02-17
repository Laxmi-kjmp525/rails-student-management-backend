class AddBoardAndSchoolClassToStudents < ActiveRecord::Migration[8.1]
  def change
    add_reference :students, :board, foreign_key: true
    add_reference :students, :school_class, foreign_key: true
  end
end
