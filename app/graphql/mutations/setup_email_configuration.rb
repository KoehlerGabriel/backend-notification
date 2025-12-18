# frozen_string_literal: true

module Mutations
  class SetupEmailConfiguration < BaseMutation
    argument :application_id, ID, required: true
    argument :smtp_host, String, required: true
    argument :smtp_port, Integer, required: true
    argument :smtp_login, String, required: false
    argument :smtp_password, String, required: false
    argument :sender_name, String, required: false
    argument :sender_email, String, required: true

    field :email_configuration, Types::EmailConfigurationType, null: true
    field :errors, [ String ], null: false

    def resolve(**attrs)
      with_record_not_found_handling do
        app = Application.find(attrs.delete(:application_id))

        config = app.email_configuration || app.build_email_configuration
        config.assign_attributes(attrs)

        if config.save
          { email_configuration: config, errors: [] }
        else
          { email_configuration: nil, errors: config.errors.full_messages }
        end
      end
    end
  end
end
