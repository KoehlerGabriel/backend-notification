# frozen_string_literal: true

FactoryBot.define do
  factory :sms_configuration do
    application
    provider { "twilio" }
  end
end
