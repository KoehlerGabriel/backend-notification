# frozen_string_literal: true

FactoryBot.define do
  factory :web_push_configuration do
    application
    site_name { "Meu Site" }
    site_url { "https://example.com" }
    welcome_link_enabled { true }
    welcome_title { "Bem-vindo!" }
    permission_message { "Concede permissão?" }
    allow_button_text { "Sim" }
    deny_button_text { "Não" }
  end
end
