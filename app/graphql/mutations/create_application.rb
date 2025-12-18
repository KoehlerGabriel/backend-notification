# frozen_string_literal: true

module Mutations
  class CreateApplication < BaseMutation
    argument :name, String, required: true
    argument :channels, [ Types::ApplicationChannelInput ], required: true

    field :application, Types::ApplicationType, null: true
    field :errors, [ String ], null: false

    def resolve(name:, channels:)
      application = Application.new(name: name)

      channels.each do |channel|
        application.application_channels.build(
          channel: channel.channel,
          enabled: channel.enabled
        )
      end

      if application.save
        { application: application, errors: [] }
      else
        { application: nil, errors: application.errors.full_messages }
      end
    end
  end
end
