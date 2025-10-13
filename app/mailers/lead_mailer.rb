class LeadMailer < ApplicationMailer
  def lead_stage_changed(lead)
    @lead = lead
    @customer = lead
    mail(
      to: lead.email,
      subject: "Actualización sobre tu solicitud de servicio con SOMOS internet"
    )
  end
end

