# frozen_string_literal: true

module Types
  class NotificationType < Types::BaseObject
    implements Types::NodeType

    field :id, ID, null: false
    field :channel, String, null: false
    field :origin, String, null: false
    field :title, String, null: true
    field :message, String, null: true
    field :link_url, String, null: true
    field :icon_url, String, null: true
    field :application, Types::ApplicationType, null: false
    field :email_template, Types::EmailTemplateType, null: true
    field :histories, [ Types::NotificationHistoryType ], null: false
    field :metadata, GraphQL::Types::JSON, null: true
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at, GraphQL::Types::ISO8601DateTime, null: false

    def channel
      # Com coluna integer, o Rails enum funciona corretamente
      object.channel.to_s
    end

    def origin
      # Com coluna integer, o Rails enum funciona corretamente
      object.origin.to_s
    end
  end
end
