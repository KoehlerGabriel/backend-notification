# frozen_string_literal: true

class SmsConfiguration < ApplicationRecord
  belongs_to :application

  PROVIDERS = %w[twilio aws_sns].freeze

  validates :provider, presence: true, length: { maximum: 100 },
    inclusion: { in: PROVIDERS, message: "deve ser um dos seguintes: #{PROVIDERS.join(', ')}" }
  validates :login, length: { maximum: 255 }, allow_blank: true
  validates :password, length: { maximum: 255 }, allow_blank: true

  validate :credentials_present_if_required

  private

  def credentials_present_if_required
    return if provider.blank?

    case provider
    when "twilio", "aws_sns"
      if login.blank? || password.blank?
        errors.add(:base, "login e password são obrigatórios para o provedor #{provider}")
      end
    end
  end
end
