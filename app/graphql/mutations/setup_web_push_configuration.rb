# frozen_string_literal: true

module Mutations
  class SetupWebPushConfiguration < BaseMutation
    argument :application_id, ID, required: true
    argument :site_name, String, required: true
    argument :site_url, String, required: true
    argument :icon_url, String, required: false
    argument :permission_message, String, required: false
    argument :allow_button_text, String, required: false
    argument :deny_button_text, String, required: false
    argument :welcome_title, String, required: false
    argument :welcome_message, String, required: false
    argument :welcome_link_enabled, Boolean, required: true
    argument :welcome_link_url, String, required: false

    field :web_push_configuration, Types::WebPushConfigurationType, null: true
    field :errors, [ String ], null: false

    def resolve(**attrs)
      with_record_not_found_handling do
        app = Application.find(attrs.delete(:application_id))

        config = app.web_push_configuration || app.build_web_push_configuration
        config.assign_attributes(attrs)

        if config.save
          { web_push_configuration: config, errors: [] }
        else
          { web_push_configuration: nil, errors: config.errors.full_messages }
        end
      end
    end
  end
end
