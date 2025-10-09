# Preview all emails at http://localhost:3000/rails/mailers/lead_mailer
class LeadMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/lead_mailer/lead_created
  def lead_created
    LeadMailer.lead_created
  end

  # Preview this email at http://localhost:3000/rails/mailers/lead_mailer/lead_stage_changed
  def lead_stage_changed
    LeadMailer.lead_stage_changed
  end
end
