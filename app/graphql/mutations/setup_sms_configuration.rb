# frozen_string_literal: true

module Mutations
  class SetupSmsConfiguration < BaseMutation
    argument :application_id, ID, required: true
    argument :provider, String, required: true
    argument :login, String, required: false
    argument :password, String, required: false

    field :sms_configuration, Types::SmsConfigurationType, null: true
    field :errors, [ String ], null: false

    def resolve(**attrs)
      with_record_not_found_handling do
        app = Application.find(attrs.delete(:application_id))

        config = app.sms_configuration || app.build_sms_configuration
        config.assign_attributes(attrs)

        if config.save
          { sms_configuration: config, errors: [] }
        else
          { sms_configuration: nil, errors: config.errors.full_messages }
        end
      end
    end
  end
end
