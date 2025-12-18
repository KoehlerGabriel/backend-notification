# frozen_string_literal: true

module Types
  module Inputs
    class EmailConfigurationInput < Types::BaseInputObject
      description "Input para configuração de Email"

      argument :smtp_host, String, required: true, description: "Host SMTP"
      argument :smtp_port, Integer, required: true, description: "Porta SMTP"
      argument :smtp_login, String, required: false, description: "Login SMTP"
      argument :smtp_password, String, required: false, description: "Senha SMTP"
      argument :sender_name, String, required: false, description: "Nome do remetente"
      argument :sender_email, String, required: true, description: "Email do remetente"
    end
  end
end
