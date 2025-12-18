# frozen_string_literal: true

class WebPushConfiguration < ApplicationRecord
  include Validatable

  belongs_to :application

  validates :site_name, :site_url, :permission_message,
    :allow_button_text, :deny_button_text, presence: true

  validates :welcome_link_enabled, inclusion: { in: [ true, false ] }

  validates :site_url, format: {
    with: /\Ahttps?:\/\/.+\z/i,
    message: "deve ser uma URL válida (http:// ou https://)"
  }

  validates :icon_url, format: {
    with: /\Ahttps?:\/\/.+\z/i,
    message: "deve ser uma URL válida (http:// ou https://)"
  }, allow_blank: true

  validates :welcome_link_url, format: {
    with: /\Ahttps?:\/\/.+\z/i,
    message: "deve ser uma URL válida (http:// ou https://)"
  }, allow_blank: true

  validates :site_name, length: { maximum: 255 }
  validates :site_url, length: { maximum: 2048 }
  validates :icon_url, length: { maximum: 2048 }, allow_blank: true
  validates :permission_message, length: { maximum: 500 }
  validates :allow_button_text, length: { maximum: 100 }
  validates :deny_button_text, length: { maximum: 100 }
  validates :welcome_title, length: { maximum: 255 }, allow_blank: true
  validates :welcome_message, length: { maximum: 1000 }, allow_blank: true
  validates :welcome_link_url, length: { maximum: 2048 }, allow_blank: true

  validate :welcome_link_url_present_if_enabled

  private

  def welcome_link_url_present_if_enabled
    return unless welcome_link_enabled?

    if welcome_link_url.blank?
      errors.add(:welcome_link_url, "deve estar presente quando welcome_link_enabled é true")
    end
  end
end
