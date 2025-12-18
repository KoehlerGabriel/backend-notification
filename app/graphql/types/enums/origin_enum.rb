# frozen_string_literal: true

module Types
  module Enums
    class OriginEnum < Types::BaseEnum
      description "Origem da notificação"

      value "PLATFORM", "Originada pela plataforma", value: "platform"
      value "API", "Originada via API", value: "api"
    end
  end
end
