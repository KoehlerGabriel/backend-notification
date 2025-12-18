# frozen_string_literal: true

module Mutations
  class ExportNotificationHistory < BaseMutation
    argument :application_id, ID, required: true
    argument :format, Types::Enums::ExportFormatEnum, required: true
    argument :start_date, GraphQL::Types::ISO8601DateTime, required: false
    argument :end_date, GraphQL::Types::ISO8601DateTime, required: false
    argument :channel, Types::Enums::ChannelEnum, required: false
    argument :origin, Types::Enums::OriginEnum, required: false

    field :file_data, String, null: true
    field :filename, String, null: true
    field :errors, [ String ], null: false

    def resolve(application_id:, format:, start_date: nil, end_date: nil, channel: nil, origin: nil)
      with_record_not_found_handling do
        filters = { start_date: start_date, end_date: end_date, channel: channel, origin: origin }
        service = ExportNotificationHistoryService.new(application_id, filters)

        file_data, filename = export_file(service, format)
        { file_data: Base64.encode64(file_data), filename: filename, errors: [] }
      end
    rescue StandardError => e
      { file_data: nil, filename: nil, errors: [ e.message ] }
    end

    private

    def export_file(service, format)
      timestamp = Time.current.strftime("%Y%m%d_%H%M%S")

      case format
      when :pdf.to_s
        [ service.export_pdf, "historico_notificacoes_#{timestamp}.pdf" ]
      when :csv.to_s
        [ service.export_csv, "historico_notificacoes_#{timestamp}.csv" ]
      end
    end
  end
end
