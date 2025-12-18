# frozen_string_literal: true

module Types
  module Inputs
    class WebPushConfigurationInput < Types::BaseInputObject
      description "Input para configuração de Web Push"

      argument :site_name, String, required: true, description: "Nome do site"
      argument :site_url, String, required: true, description: "URL do site"
      argument :icon_url, String, required: false, description: "URL do ícone"
      argument :permission_message, String, required: false, description: "Mensagem de permissão"
      argument :allow_button_text, String, required: false, description: "Texto do botão permitir"
      argument :deny_button_text, String, required: false, description: "Texto do botão negar"
      argument :welcome_title, String, required: false, description: "Título de boas-vindas"
      argument :welcome_message, String, required: false, description: "Mensagem de boas-vindas"
      argument :welcome_link_enabled, Boolean, required: true, description: "Link de boas-vindas habilitado"
      argument :welcome_link_url, String, required: false, description: "URL do link de boas-vindas"
    end
  end
end
