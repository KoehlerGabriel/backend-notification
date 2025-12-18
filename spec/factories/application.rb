# frozen_string_literal: true

FactoryBot.define do
  factory :application do
    name { Faker::App.name }
  end
end
