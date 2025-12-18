# frozen_string_literal: true

module Mutations
  class CreateWebPushSubscription < BaseMutation
    argument :application_id, ID, required: true
    argument :endpoint, String, required: true
    argument :p256dh, String, required: true
    argument :auth, String, required: true

    field :web_push_subscription, Types::WebPushSubscriptionType, null: true
    field :errors, [ String ], null: false

    def resolve(application_id:, endpoint:, p256dh:, auth:)
      with_record_not_found_handling do
        application = Application.find(application_id)

        subscription = application.web_push_subscriptions.find_or_initialize_by(endpoint: endpoint)
        subscription.assign_attributes(p256dh: p256dh, auth: auth)

        if subscription.save
          { web_push_subscription: subscription, errors: [] }
        else
          { web_push_subscription: nil, errors: subscription.errors.full_messages }
        end
      end
    end
  end
end
