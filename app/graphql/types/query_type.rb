# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
    field :node, Types::NodeType, null: true, description: "Fetches an object given its ID." do
      argument :id, ID, required: true, description: "ID of the object."
    end

    def node(id:)
      context.schema.object_from_id(id, context)
    end

    field :nodes, [ Types::NodeType, null: true ], null: true, description: "Fetches a list of objects given a list of IDs." do
      argument :ids, [ ID ], required: true, description: "IDs of the objects."
    end

    def nodes(ids:)
      ids.map { |id| context.schema.object_from_id(id, context) }
    end

    field :applications, resolver: Resolvers::ApplicationsResolver
    field :application, resolver: Resolvers::ApplicationResolver

    field :notification, resolver: Resolvers::NotificationResolver
    field :notification_histories, resolver: Resolvers::NotificationHistoriesResolver

    field :email_templates, resolver: Resolvers::EmailTemplatesResolver

    field :web_push_subscriptions, resolver: Resolvers::WebPushSubscriptionsResolver
  end
end
