# frozen_string_literal: true

FactoryBot.define do
  factory :email_configuration do
    application
    smtp_host { "smtp.gmail.com" }
    smtp_port { 587 }
    smtp_login { Faker::Internet.email }
    smtp_password { Faker::Internet.password }
    sender_email { Faker::Internet.email }
  end
end
