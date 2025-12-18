# frozen_string_literal: true

FactoryBot.define do
  factory :web_push_subscription do
    association :application
    endpoint { Faker::Internet.url }
    p256dh { Faker::Alphanumeric.alphanumeric(number: 88) }
    auth { Faker::Alphanumeric.alphanumeric(number: 24) }
  end
end
