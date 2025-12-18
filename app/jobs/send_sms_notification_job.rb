# frozen_string_literal: true

class SendSmsNotificationJob < ApplicationJob
  queue_as :default

  def perform(notification_id)
    notification = Notification.find(notification_id)
    application = notification.application
    sms_config = application.sms_configuration

    return unless sms_config

    recipients = notification.metadata["recipients"] || []

    recipients.each do |recipient|
      history = notification.notification_histories.find_by(recipient: recipient)
      next unless history

      begin
        send_sms(notification, recipient, sms_config)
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

  def send_sms(notification, recipient, sms_config)
    case sms_config.provider
    when "twilio"
      send_via_twilio(notification, recipient, sms_config)
    when "aws_sns"
      send_via_aws_sns(notification, recipient, sms_config)
    else
      raise "Provedor de SMS não suportado: #{sms_config.provider}"
    end
  end

  def send_via_twilio(notification, recipient, sms_config)
    # Implementação Pendente
    Rails.logger.info("Enviando SMS via Twilio para #{recipient}: #{notification.message}")
  end

  def send_via_aws_sns(notification, recipient, sms_config)
    # Implementação Pendente
    Rails.logger.info("Enviando SMS via AWS SNS para #{recipient}: #{notification.message}")
  end
end
