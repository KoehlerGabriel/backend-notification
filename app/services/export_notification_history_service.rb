# frozen_string_literal: true

require "csv"

class ExportNotificationHistoryService
  def initialize(application_id, filters = {})
    @application_id = application_id
    @filters = filters
  end

  def export_pdf
    histories = fetch_histories
    pdf = Prawn::Document.new

    pdf.text "Histórico de Notificações", size: 20, style: :bold
    pdf.move_down 20

    histories.each do |history|
      pdf.text "ID: #{history.id}", size: 12, style: :bold
      pdf.text "Canal: #{history.notification.channel}"
      pdf.text "Destinatário: #{history.recipient}"
      pdf.text "Status: #{history.status}"
      pdf.text "Enviado em: #{history.sent_at&.strftime('%d/%m/%Y %H:%M')}"
      pdf.text "Recebido em: #{history.received_at&.strftime('%d/%m/%Y %H:%M')}"
      pdf.text "Lido em: #{history.read_at&.strftime('%d/%m/%Y %H:%M')}"
      pdf.move_down 10
    end

    pdf.render
  end

  def export_csv
    histories = fetch_histories

    CSV.generate(col_sep: ";") do |csv|
      csv << [
        "ID", "Canal", "Origem", "Destinatário", "Status",
        "Enviado em", "Recebido em", "Lido em", "Título", "Mensagem"
      ]

      histories.find_each do |history|
        csv << [
          history.id,
          history.notification.channel,
          history.notification.origin,
          history.recipient,
          history.status,
          history.sent_at&.strftime("%d/%m/%Y %H:%M"),
          history.received_at&.strftime("%d/%m/%Y %H:%M"),
          history.read_at&.strftime("%d/%m/%Y %H:%M"),
          history.notification.title,
          history.notification.message
        ]
      end
    end
  end

  private

  def fetch_histories
    application = Application.find(@application_id)
    histories = NotificationHistory.joins(:notification)
                                   .where(notifications: { application_id: application.id })

    histories = histories.by_date_range(@filters[:start_date], @filters[:end_date]) if @filters[:start_date] && @filters[:end_date]
    histories = histories.by_channel(@filters[:channel]) if @filters[:channel]
    histories = histories.by_origin(@filters[:origin]) if @filters[:origin]

    histories.order(created_at: :desc)
  end
end
