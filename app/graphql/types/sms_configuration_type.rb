# frozen_string_literal: true

module Types
  class SmsConfigurationType < Types::BaseObject
    field :id, ID, null: false
    field :provider, String, null: false
    field :login, String, null: true
  end
end
