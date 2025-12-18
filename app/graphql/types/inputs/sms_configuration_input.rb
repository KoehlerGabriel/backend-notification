# frozen_string_literal: true

module Types
  module Inputs
    class SmsConfigurationInput < Types::BaseInputObject
      description "Input para configuração de SMS"

      argument :provider, String, required: true, description: "Provedor SMS"
      argument :login, String, required: false, description: "Login"
      argument :password, String, required: false, description: "Senha"
    end
  end
end
