# frozen_string_literal: true

module Types
  class WebPushSubscriptionType < Types::BaseObject
    implements Types::NodeType

    field :id, ID, null: false
    field :endpoint, String, null: false
    field :p256dh, String, null: false
    field :auth, String, null: false
    field :application, Types::ApplicationType, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at, GraphQL::Types::ISO8601DateTime, null: false
  end
end
