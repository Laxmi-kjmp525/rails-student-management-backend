require "test_helper"

class StudentMailerTest < ActionMailer::TestCase
  test "new_student_email" do
    mail = StudentMailer.new_student_email
    assert_equal "New student email", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end
end
