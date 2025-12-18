# frozen_string_literal: true

FactoryBot.define do
  factory :application_channel do
    application
    channel { "web_push" }
    enabled { true }
  end
end
