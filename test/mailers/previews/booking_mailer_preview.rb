# Preview all emails at http://localhost:3000/rails/mailers/booking_mailer
class BookingMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/booking_mailer/booking_created
  def booking_created
    BookingMailer.booking_created
  end

  # Preview this email at http://localhost:3000/rails/mailers/booking_mailer/booking_confirmed
  def booking_confirmed
    BookingMailer.booking_confirmed
  end

  # Preview this email at http://localhost:3000/rails/mailers/booking_mailer/booking_reminder
  def booking_reminder
    BookingMailer.booking_reminder
  end
end
