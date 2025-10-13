# Preview all emails at http://localhost:3000/rails/mailers/booking_mailer
class BookingMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/booking_mailer/booking_created
  def booking_created
    
    building = Building.first || Building.create!(
      name: "Torre Empresarial Centro",
      address: "Carrera 15 #93-47, Bogotá"
    )
    
    lead = Lead.new(
      first_name: "Carlos",
      last_name: "Rodríguez",
      email: "carlos.rodriguez@empresa.com",
      phone: "310-555-7890",
      interested_plan: "pro",
      building: building,
      stage: "scheduled"
    )
    
    booking = Booking.new(
      id: 42,
      lead: lead,
      scheduled_date: Date.current + 3.days,
      scheduled_time: Time.parse("14:30"),
      status: "pending"
    )
    
    BookingMailer.booking_created(booking)
  end

 
  def booking_confirmed
   
    building = Building.first || Building.create!(
      name: "Edificio Residencial Norte",
      address: "Calle 127 #15-20, Bogotá"
    )
    
    lead = Lead.new(
      first_name: "Ana",
      last_name: "González",
      email: "ana.gonzalez@email.com",
      phone: "300-123-4567",
      interested_plan: "essential",
      building: building,
      stage: "scheduled"
    )
    
    booking = Booking.new(
      id: 15,
      lead: lead,
      scheduled_date: Date.current + 1.day,
      scheduled_time: Time.parse("10:00"),
      status: "confirmed"
    )
    
    BookingMailer.booking_confirmed(booking)
  end
end
