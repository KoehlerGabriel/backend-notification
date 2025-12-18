# frozen_string_literal: true

class WebPushSubscription < ApplicationRecord
  include Validatable

  belongs_to :application

  validates :endpoint, :p256dh, :auth, presence: true
  validates :endpoint, uniqueness: { scope: :application_id }

  validates :endpoint, format: {
    with: /\Ahttps?:\/\/.+\z/i,
    message: "deve ser uma URL válida (http:// ou https://)"
  }

  validates :endpoint, length: { maximum: 2048 }
  validates :p256dh, length: { maximum: 500 }
  validates :auth, length: { maximum: 500 }
end
