class BookingMailer < ApplicationMailer
  def booking_created(booking)
    @booking = booking
    @lead = booking.lead
    @customer = @lead.customer || @lead  # Si no hay customer, usar lead
    mail(
      to: @lead.email,
      subject: "Tu cita se agendo correctamente! - SOMOS internet"
    )
  end

  def booking_confirmed(booking)
    @booking = booking
    @lead = booking.lead
    @customer = @lead.customer || @lead  # Si no hay customer, usar lead
    mail(
      to: @lead.email,
      subject: "Confirmación de tu cita - SOMOS internet"
    )
  end
end