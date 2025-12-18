# frozen_string_literal: true

module Resolvers
  class NotificationHistoriesResolver < BaseResolver
    type [ Types::NotificationHistoryType ], null: false
    description "Busca histórico de notificações com filtros"

    argument :application_id, ID, required: true, description: "ID do aplicativo"
    argument :start_date, GraphQL::Types::ISO8601DateTime, required: false, description: "Data inicial"
    argument :end_date, GraphQL::Types::ISO8601DateTime, required: false, description: "Data final"
    argument :channel, String, required: false, description: "Canal da notificação (email, sms, web_push)"
    argument :origin, String, required: false, description: "Origem da notificação (platform, api)"

    def resolve(application_id:, start_date: nil, end_date: nil, channel: nil, origin: nil)
      histories = NotificationHistory.joins(:notification)
                                     .where(notifications: { application_id: application_id })

      histories = histories.by_date_range(start_date, end_date) if start_date && end_date
      histories = histories.by_channel(channel) if channel
      histories = histories.by_origin(origin) if origin

      histories
    end
  end
end
