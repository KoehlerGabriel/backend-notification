# frozen_string_literal: true

FactoryBot.define do
  factory :email_template do
    association :application
    name { Faker::Lorem.word }
    content { "<html><body>#{Faker::Lorem.paragraph}</body></html>" }
  end
end
