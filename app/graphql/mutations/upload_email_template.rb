# frozen_string_literal: true

module Mutations
  class UploadEmailTemplate < BaseMutation
    argument :application_id, ID, required: true
    argument :name, String, required: true
    argument :content, String, required: true

    field :email_template, Types::EmailTemplateType, null: true
    field :errors, [ String ], null: false

    def resolve(application_id:, name:, content:)
      with_record_not_found_handling do
        application = Application.find(application_id)

        template = application.email_templates.build(name: name, content: content)

        if template.save
          { email_template: template, errors: [] }
        else
          { email_template: nil, errors: template.errors.full_messages }
        end
      end
    end
  end
end
