require "test_helper"

class BookingMailerTest < ActionMailer::TestCase
  test "booking_created" do
    booking = bookings(:scheduled_booking)
    mail = BookingMailer.booking_created(booking)
    
    assert_equal "Tu cita se agendo correctamente! - SOMOS internet", mail.subject
    assert_equal [booking.lead.email], mail.to
    assert_equal ["noreply@somos-internet.com"], mail.from
    assert_match "booking_created", mail.body.encoded
  end

  test "booking_confirmed" do
    booking = bookings(:completed_booking)
    mail = BookingMailer.booking_confirmed(booking)
    
    assert_equal "Confirmación de tu cita - SOMOS internet", mail.subject
    assert_equal [booking.lead.email], mail.to
    assert_equal ["noreply@somos-internet.com"], mail.from
    assert_match "booking_confirmed", mail.body.encoded
  end
end
