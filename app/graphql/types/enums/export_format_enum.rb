# frozen_string_literal: true

module Types
  module Enums
    class ExportFormatEnum < Types::BaseEnum
      description "Formatos de exportação disponíveis"

      value "pdf", "Exportar em PDF"
      value "csv", "Exportar em CSV"
    end
  end
end
