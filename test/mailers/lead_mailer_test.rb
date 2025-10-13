require "test_helper"

class LeadMailerTest < ActionMailer::TestCase
  test "lead_stage_changed" do
    lead = leads(:future_customer)
    mail = LeadMailer.lead_stage_changed(lead)
    
    assert_equal "Actualización sobre tu solicitud de servicio con SOMOS internet", mail.subject
    assert_equal [lead.email], mail.to
    assert_equal ["noreply@somos-internet.com"], mail.from
    assert_match lead.first_name, mail.body.encoded
  end
end
