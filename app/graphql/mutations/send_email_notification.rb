# frozen_string_literal: true

module Mutations
  class SendEmailNotification < BaseMutation
    argument :application_id, ID, required: true
    argument :email_template_id, ID, required: true
    argument :recipients, [ String ], required: true
    argument :subject, String, required: false

    field :notification, Types::NotificationType, null: true
    field :errors, [ String ], null: false

    def resolve(application_id:, email_template_id:, recipients:, subject: nil)
      with_record_not_found_handling do
        application = Application.find(application_id)
        email_template = application.email_templates.find(email_template_id)

        notification = application.notifications.build(
          channel: :email,
          origin: :platform,
          title: subject || "Notificação",
          message: email_template.content,
          email_template_id: email_template_id,
          metadata: { recipients: recipients }
        )

        if notification.save
          notification.reload
          create_notification_histories(notification, recipients)
          SendEmailNotificationJob.perform_later(notification.id)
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
