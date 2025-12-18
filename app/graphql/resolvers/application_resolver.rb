# frozen_string_literal: true

module Resolvers
  class ApplicationResolver < BaseResolver
    type Types::ApplicationType, null: true
    description "Busca um aplicativo por ID"

    argument :id, ID, required: true, description: "ID do aplicativo"

    def resolve(id:)
      Application.find_by(id: id)
    end
  end
end
