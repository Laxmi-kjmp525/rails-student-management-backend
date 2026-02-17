class StudentMailer < ApplicationMailer
  default from: "no-reply@example.com"

  def new_student_email(student)
    @student = student
    mail(to: "admin@example.com", subject: "New Student Created")
  end
end
