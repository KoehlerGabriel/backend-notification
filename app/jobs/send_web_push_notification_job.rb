# frozen_string_literal: true

class SendWebPushNotificationJob < ApplicationJob
  queue_as :default

  def perform(notification_id, subscription_ids = nil)
    notification = Notification.find(notification_id)
    application = notification.application

    return unless application.web_push_configuration

    subscriptions = if subscription_ids
                     application.web_push_subscriptions.where(id: subscription_ids)
    else
                     application.web_push_subscriptions
    end

    subscriptions.find_each do |subscription|
      history = notification.notification_histories.find_or_initialize_by(recipient: subscription.endpoint)
      history.status = :pending
      history.save!

      begin
        send_web_push(notification, subscription, application.web_push_configuration)
        history.update!(
          status: :sent,
          sent_at: Time.current
        )
      rescue StandardError => e
        history.update!(
          status: :failed,
          sent_at: Time.current,
          metadata: { error: e.message }
        )
      end
    end
  end

  private

  def send_web_push(notification, subscription, config)
    payload = {
      title: notification.title,
      body: notification.message,
      icon: notification.icon_url || config.icon_url,
      url: notification.link_url
    }

    WebPushService.send(
      endpoint: subscription.endpoint,
      p256dh: subscription.p256dh,
      auth: subscription.auth,
      payload: payload,
      vapid_public_key: ENV.fetch("VAPID_PUBLIC_KEY", ""),
      vapid_private_key: ENV.fetch("VAPID_PRIVATE_KEY", ""),
      vapid_subject: config.site_url
    )
  end
end
