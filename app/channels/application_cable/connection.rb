# frozen_string_literal: true

module ApplicationCable
  class Connection < ActionCable::Connection::Base
    # Você pode adicionar autenticação aqui se necessário
    # Por enquanto, permite conexões não autenticadas para desenvolvimento local
  end
end

