# frozen_string_literal: true

module Types
  class EmailTemplateType < Types::BaseObject
    implements Types::NodeType

    field :id, ID, null: false
    field :name, String, null: false
    field :content, String, null: true
    field :application, Types::ApplicationType, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at, GraphQL::Types::ISO8601DateTime, null: false
  end
end
