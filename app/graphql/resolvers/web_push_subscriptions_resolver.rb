# frozen_string_literal: true

module Resolvers
  class WebPushSubscriptionsResolver < BaseResolver
    type [ Types::WebPushSubscriptionType ], null: false
    description "Lista inscrições web push de um aplicativo"

    argument :application_id, ID, required: true, description: "ID do aplicativo"

    def resolve(application_id:)
      WebPushSubscription.where(application_id: application_id)
    end
  end
end
