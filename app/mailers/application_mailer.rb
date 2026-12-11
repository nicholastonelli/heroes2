class ApplicationMailer < ActionMailer::Base
  default from: -> { ENV.fetch("MAILER_FROM") { ENV.fetch("SMTP_USERNAME", "noreply@heroes2.local") } }
  layout "mailer"
end
