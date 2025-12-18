# frozen_string_literal: true

module Mutations
  class SendWebPushNotification < BaseMutation
    argument :application_id, ID, required: true
    argument :title, String, required: false
    argument :message, String, required: true
    argument :icon_url, String, required: false
    argument :link_url, String, required: false
    argument :subscription_ids, [ ID ], required: false

    field :notification, Types::NotificationType, null: true
    field :errors, [ String ], null: false

    def resolve(application_id:, message:, title: nil, icon_url: nil, link_url: nil, subscription_ids: nil)
      with_record_not_found_handling do
        application = Application.find(application_id)

        notification = application.notifications.build(
          channel: :web_push,
          origin: :platform,
          title: title,
          message: message,
          icon_url: icon_url,
          link_url: link_url
        )

        if notification.save
          notification.reload
          SendWebPushNotificationJob.perform_later(notification.id, subscription_ids)
          { notification: notification, errors: [] }
        else
          { notification: nil, errors: notification.errors.full_messages }
        end
      end
    end
  end
end
