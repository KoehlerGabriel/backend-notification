# frozen_string_literal: true

class ApplicationMailer < ActionMailer::Base
  default from: "from@example.com"
  layout "mailer"

  def notification_email(to:, subject:, body:, from_email:, from_name:)
    mail(
      to: to,
      subject: subject,
      from: from_name.present? ? "#{from_name} <#{from_email}>" : from_email,
      body: body,
      content_type: "text/html"
    ) do |format|
      format.html { render inline: body }
    end
  end
end
