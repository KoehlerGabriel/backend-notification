# frozen_string_literal: true

module Resolvers
  class ApplicationsResolver < BaseResolver
    type [ Types::ApplicationType ], null: false
    description "Lista todos os aplicativos"

    def resolve
      Application.all
    end
  end
end
