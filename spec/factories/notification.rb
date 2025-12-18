# frozen_string_literal: true

FactoryBot.define do
  factory :notification do
    association :application
    channel { :web_push }
    origin { :platform }
    title { Faker::Lorem.sentence }
    message { Faker::Lorem.paragraph }
    link_url { Faker::Internet.url }
    icon_url { Faker::Internet.url }

    trait :email do
      channel { :email }
      title { nil }
      link_url { nil }
      icon_url { nil }

      after(:build) do |notification|
        notification.email_template ||= build(:email_template, application: notification.application)
      end

      before(:create) do |notification|
        notification.email_template = create(:email_template, application: notification.application) if notification.email_template&.new_record?
      end
    end

    trait :sms do
      channel { :sms }
      title { nil }
      link_url { nil }
      icon_url { nil }
    end

    trait :api_origin do
      origin { :api }
    end
  end
end
