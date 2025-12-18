# frozen_string_literal: true

module Resolvers
  class NotificationResolver < BaseResolver
    type Types::NotificationType, null: true
    description "Busca uma notificação por ID"

    argument :id, ID, required: true, description: "ID da notificação"

    def resolve(id:)
      Notification.find_by(id: id)
    end
  end
end
