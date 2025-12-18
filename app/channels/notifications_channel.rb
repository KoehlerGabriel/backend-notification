# frozen_string_literal: true

# Canal para receber notificações web-push em tempo real no localhost
class NotificationsChannel < ApplicationCable::Channel
  def subscribed
    stream_from "notifications"
    Rails.logger.info "Cliente conectado ao canal de notificações"
  end

  def unsubscribed
    Rails.logger.info "Cliente desconectado do canal de notificações"
  end
end

