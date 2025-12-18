# frozen_string_literal: true

module Mutations
  class SendSmsNotification < BaseMutation
    argument :application_id, ID, required: true
    argument :message, String, required: true
    argument :recipients, [ String ], required: true

    field :notification, Types::NotificationType, null: true
    field :errors, [ String ], null: false

    def resolve(application_id:, message:, recipients:)
      with_record_not_found_handling do
        application = Application.find(application_id)

        notification = application.notifications.build(
          channel: :sms,
          origin: :platform,
          message: message,
          metadata: { recipients: recipients }
        )

        if notification.save
          notification.reload
          create_notification_histories(notification, recipients)
          SendSmsNotificationJob.perform_later(notification.id)
          { notification: notification, errors: [] }
        else
          { notification: nil, errors: notification.errors.full_messages }
        end
      end
    end

    private

    def create_notification_histories(notification, recipients)
      recipients.each do |recipient|
        notification.notification_histories.create!(recipient: recipient, status: :pending)
      end
    end
  end
end
