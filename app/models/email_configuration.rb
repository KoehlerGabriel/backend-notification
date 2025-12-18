# frozen_string_literal: true

class EmailConfiguration < ApplicationRecord
  include Validatable

  belongs_to :application

  validates :smtp_host, :smtp_port, :smtp_login, :smtp_password,
    :sender_email, presence: true

  validates :sender_email, format: {
    with: /\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i,
    message: "deve ser um email válido"
  }

  validates :smtp_host, format: {
    with: /\A([a-z0-9]([a-z0-9\-]{0,61}[a-z0-9])?\.)+[a-z]{2,}\z|\A(\d{1,3}\.){3}\d{1,3}\z|\Alocalhost\z/i,
    message: "deve ser um hostname ou IP válido"
  }

  validates :smtp_port, numericality: {
    only_integer: true,
    greater_than: 0,
    less_than_or_equal_to: 65_535,
    message: "deve ser uma porta válida (1-65535)"
  }

  validates :smtp_login, length: { maximum: 255 }
  validates :smtp_password, length: { maximum: 255 }
  validates :sender_name, length: { maximum: 255 }, allow_blank: true
  validates :sender_email, length: { maximum: 255 }
end
