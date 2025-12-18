# frozen_string_literal: true

module Types
  class WebPushConfigurationType < Types::BaseObject
    field :id, ID, null: false
    field :site_name, String, null: false
    field :site_url, String, null: false
    field :icon_url, String, null: true

    field :permission_message, String, null: true
    field :allow_button_text, String, null: true
    field :deny_button_text, String, null: true

    field :welcome_title, String, null: true
    field :welcome_message, String, null: true
    field :welcome_link_enabled, Boolean, null: false
    field :welcome_link_url, String, null: true
  end
end
