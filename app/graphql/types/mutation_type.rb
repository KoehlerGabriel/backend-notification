# frozen_string_literal: true

module Types
  class MutationType < Types::BaseObject
    field :create_application, mutation: Mutations::CreateApplication

    field :setup_web_push_configuration, mutation: Mutations::SetupWebPushConfiguration
    field :setup_email_configuration, mutation: Mutations::SetupEmailConfiguration
    field :setup_sms_configuration, mutation: Mutations::SetupSmsConfiguration

    field :upload_email_template, mutation: Mutations::UploadEmailTemplate

    field :send_web_push_notification, mutation: Mutations::SendWebPushNotification
    field :send_email_notification, mutation: Mutations::SendEmailNotification
    field :send_sms_notification, mutation: Mutations::SendSmsNotification

    field :export_notification_history, mutation: Mutations::ExportNotificationHistory
    field :create_web_push_subscription, mutation: Mutations::CreateWebPushSubscription
  end
end
