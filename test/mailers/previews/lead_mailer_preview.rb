# Preview all emails at http://localhost:3000/rails/mailers/lead_mailer
class LeadMailerPreview < ActionMailer::Preview
  def lead_stage_changed
    building = Building.first || Building.create!(
      name: "Torre Ejemplo",
      address: "Calle 123 #45-67"
    )
    
    lead = Lead.new(
      first_name: "María",
      last_name: "González",
      email: "maria@example.com", 
      phone: "301-987-6543",
      interested_plan: "pro",
      building: building,
      stage: "scheduled"
    )
    LeadMailer.lead_stage_changed(lead)
  end
end