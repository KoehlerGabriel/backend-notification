# frozen_string_literal: true

module Types
  class ApplicationChannelInput < Types::BaseInputObject
    argument :channel, String, required: true
    argument :enabled, Boolean, required: true
  end
end
