# Preview all emails at http://localhost:3000/rails/mailers/student_mailer
class StudentMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/student_mailer/new_student_email
  def new_student_email
    StudentMailer.new_student_email
  end
end
