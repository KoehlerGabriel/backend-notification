# frozen_string_literal: true

module Resolvers
  class EmailTemplatesResolver < BaseResolver
    type [ Types::EmailTemplateType ], null: false
    description "Lista templates de email de um aplicativo"

    argument :application_id, ID, required: true, description: "ID do aplicativo"

    def resolve(application_id:)
      EmailTemplate.where(application_id: application_id)
    end
  end
end
