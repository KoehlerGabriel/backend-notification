# frozen_string_literal: true

module Types
  class ApplicationType < Types::BaseObject
    implements Types::NodeType

    field :id, ID, null: false
    field :name, String, null: false
    field :channels, [ Types::ApplicationChannelType ], null: false

    field :web_push_configuration, Types::WebPushConfigurationType, null: true
    field :email_configuration, Types::EmailConfigurationType, null: true
    field :sms_configuration, Types::SmsConfigurationType, null: true

    field :email_templates, [ Types::EmailTemplateType ], null: false
    field :web_push_subscriptions, [ Types::WebPushSubscriptionType ], null: false
    field :notifications, [ Types::NotificationType ], null: false

    def channels
      object.application_channels
    end
  end
end
