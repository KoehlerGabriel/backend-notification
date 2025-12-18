# frozen_string_literal: true

FactoryBot.define do
  factory :notification_history do
    association :notification
    recipient { Faker::Internet.email }
    status { :pending }

    trait :sent do
      status { :sent }
      sent_at { Time.current }
    end

    trait :received do
      status { :received }
      sent_at { Time.current }
      received_at { Time.current }
    end

    trait :read do
      status { :read }
      sent_at { Time.current }
      received_at { Time.current }
      read_at { Time.current }
    end

    trait :failed do
      status { :failed }
      sent_at { Time.current }
      metadata { { error: "Erro ao enviar" } }
    end
  end
end
