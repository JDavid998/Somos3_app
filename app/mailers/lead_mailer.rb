class LeadMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.lead_mailer.lead_created.subject
  #
  def lead_created
    @greeting = "Hi"

    mail to: "to@example.org"
  end

  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.lead_mailer.lead_stage_changed.subject
  #
  def lead_stage_changed
    @greeting = "Hi"

    mail to: "to@example.org"
  end
end
