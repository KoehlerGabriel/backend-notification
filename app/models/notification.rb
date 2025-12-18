# frozen_string_literal: true

class Notification < ApplicationRecord
  include Validatable

  belongs_to :application
  belongs_to :email_template, optional: true
  has_many :notification_histories, dependent: :destroy

  enum :channel, { web_push: 0, email: 1, sms: 2 }
  enum :origin, { api: 0, platform: 1 }

  validates :channel, :origin, presence: true
  validates :title, presence: true, if: -> { web_push? }
  validates :message, presence: true
  validates :email_template_id, presence: true, if: -> { email? && platform? }

  validates :title, length: { maximum: 255 }, allow_blank: true
  validates :message, length: { maximum: 5000 }
  validates :link_url, format: {
    with: /\Ahttps?:\/\/.+\z/i,
    message: "deve ser uma URL válida (http:// ou https://)"
  }, allow_blank: true

  validates :icon_url, format: {
    with: /\Ahttps?:\/\/.+\z/i,
    message: "deve ser uma URL válida (http:// ou https://)"
  }, allow_blank: true

  validates :link_url, length: { maximum: 2048 }, allow_blank: true
  validates :icon_url, length: { maximum: 2048 }, allow_blank: true

  validate :email_template_belongs_to_application

  private

  def email_template_belongs_to_application
    return unless email_template_id.present?

    return if email_template&.application_id == application_id

    errors.add(:email_template_id, "deve pertencer à mesma application")
  end
end
