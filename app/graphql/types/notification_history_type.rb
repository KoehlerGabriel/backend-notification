# frozen_string_literal: true

module Types
  class NotificationHistoryType < Types::BaseObject
    implements Types::NodeType

    field :id, ID, null: false
    field :recipient, String, null: false
    field :status, String, null: false
    field :origin, String, null: false
    field :sent_at, GraphQL::Types::ISO8601DateTime, null: true
    field :received_at, GraphQL::Types::ISO8601DateTime, null: true
    field :read_at, GraphQL::Types::ISO8601DateTime, null: true
    field :notification, Types::NotificationType, null: false
    field :metadata, GraphQL::Types::JSON, null: true
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at, GraphQL::Types::ISO8601DateTime, null: false

    def status
      # Com coluna integer, o Rails enum funciona corretamente
      object.status.to_s
    end

    def origin
      object.notification.origin.to_s
    end
  end
end
