# app/graphql/types/web_push_subscription_input.rb
module Types
  class WebPushSubscriptionInput < Types::BaseInputObject
    # se tiver graphql_name aqui, deixe assim:
    graphql_name "WebPushSubscriptionInput"

    argument :application_id, ID,     required: true
    argument :endpoint,       String, required: true
    argument :p256dh,         String, required: true
    argument :auth,           String, required: true
  end
end
