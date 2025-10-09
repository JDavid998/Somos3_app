class ApplicationMailer < ActionMailer::Base
  default from: ENV['SENDGRID_FROM_EMAIL'] || "noreply@somos-internet.com"
  layout "mailer"
end
