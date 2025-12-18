# frozen_string_literal: true

module Types
  module Enums
    class ChannelEnum < Types::BaseEnum
      description "Canais de notificação disponíveis"

      value "EMAIL", "Notificação por email", value: "email"
      value "SMS", "Notificação por SMS", value: "sms"
      value "WEB_PUSH", "Notificação Web Push", value: "web_push"
    end
  end
end
