# frozen_string_literal: true

module Types
  module Enums
    class NotificationStatusEnum < Types::BaseEnum
      description "Status de uma notificação"

      value "PENDING", "Aguardando envio", value: "pending"
      value "SENT", "Enviada com sucesso", value: "sent"
      value "FAILED", "Falha no envio", value: "failed"
    end
  end
end
