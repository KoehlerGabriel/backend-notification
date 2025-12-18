# frozen_string_literal: true

class SendEmailNotificationJob < ApplicationJob
  queue_as :default

  def perform(notification_id)
    notification = Notification.find(notification_id)
    application = notification.application
    email_config = application.email_configuration

    return unless email_config

    recipients = notification.metadata["recipients"] || []

    recipients.each do |recipient|
      history = notification.notification_histories.find_by(recipient: recipient)
      next unless history

      begin
        send_email(notification, recipient, email_config, application)
        history.update!(
          status: :sent,
          sent_at: Time.current
        )
      rescue StandardError => e
        history.update!(
          status: :failed,
          sent_at: Time.current,
          metadata: { error: e.message }
        )
      end
    end
  end

  private

  def send_email(notification, recipient, email_config, application)
    template = notification.email_template
    content = template&.content || notification.message

    mail = ApplicationMailer.notification_email(
      to: recipient,
      subject: notification.title,
      body: content,
      from_email: email_config.sender_email,
      from_name: email_config.sender_name
    )

    mail.delivery_method.settings.merge!(
      address: email_config.smtp_host,
      port: email_config.smtp_port,
      user_name: email_config.smtp_login,
      password: email_config.smtp_password,
      authentication: :plain,
      enable_starttls_auto: true
    )

    mail.deliver_now
  end
end
