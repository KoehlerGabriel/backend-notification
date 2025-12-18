# frozen_string_literal: true

module Types
  class EmailConfigurationType < Types::BaseObject
    field :id, ID, null: false
    field :smtp_host, String, null: false
    field :smtp_port, Integer, null: false
    field :smtp_login, String, null: false
    field :smtp_password, String, null: false
    field :sender_name, String, null: true
    field :sender_email, String, null: false
  end
end
