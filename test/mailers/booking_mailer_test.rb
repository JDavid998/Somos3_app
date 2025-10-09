require "test_helper"

class BookingMailerTest < ActionMailer::TestCase
  test "booking_created" do
    mail = BookingMailer.booking_created
    assert_equal "Booking created", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end

  test "booking_confirmed" do
    mail = BookingMailer.booking_confirmed
    assert_equal "Booking confirmed", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end

  test "booking_reminder" do
    mail = BookingMailer.booking_reminder
    assert_equal "Booking reminder", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end
end
