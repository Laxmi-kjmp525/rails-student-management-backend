class Student < ApplicationRecord
  belongs_to :board
  belongs_to :school_class
  has_one_attached :photo

  after_create :send_admin_email

  private

  def send_admin_email
    StudentMailer.new_student_email(self).deliver_now
  end
end
