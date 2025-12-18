# frozen_string_literal: true

class NotificationHistory < ApplicationRecord
  include Validatable

  belongs_to :notification

  enum :status, { pending: 0, sent: 1, received: 2, read: 3, failed: 4 }

  validates :recipient, :status, presence: true
  validates :recipient, length: { maximum: 255 }

  validate :validate_recipient_format

  scope :by_channel, ->(channel) { joins(:notification).where(notifications: { channel: Notification.channels[channel] }) }
  scope :by_origin, ->(origin) { joins(:notification).where(notifications: { origin: Notification.origins[origin] }) }
  scope :by_date_range, ->(start_date, end_date) { where(created_at: start_date..end_date) }

  private

  def validate_recipient_format
    return if recipient.blank?

    case notification&.channel
    when "email"
      unless valid_email?(recipient)
        errors.add(:recipient, "deve ser um email válido para notificações por email")
      end
    when "sms"
      unless valid_phone?(recipient)
        errors.add(:recipient, "deve ser um número de telefone válido para notificações por SMS")
      end
    when "web_push"
      # Para web_push, o recipient pode ser um endpoint ou identificador
      # Não há validação específica necessária
    end
  end
end
