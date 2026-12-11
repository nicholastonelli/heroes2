class UserMailer < ApplicationMailer
    default from: -> { ENV.fetch("MAILER_FROM") { ENV.fetch("SMTP_USERNAME", "noreply@heroes2.local") } }


  def welcome_email(user)
    @user = user
    mail(to: @user.email_address, subject: "Welcome to Heroes App!")
  end

  def campaign_message(sender:, recipient:, subject:, body:)
    @sender = sender
    @recipient = recipient
    @body = body

    mail(
      to: @recipient.email_address,
      reply_to: @sender.email_address,
      subject: "[Heroes App] #{subject}"
    )
  end
end
