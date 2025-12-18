# frozen_string_literal: true

class Application < ApplicationRecord
  has_many :application_channels, dependent: :destroy

  has_one :email_configuration, dependent: :destroy
  has_one :sms_configuration, dependent: :destroy
  has_one :web_push_configuration, dependent: :destroy

  has_many :email_templates, dependent: :destroy
  has_many :web_push_subscriptions, dependent: :destroy
  has_many :notifications, dependent: :destroy

  validates :name, presence: true, length: { maximum: 255 }
end
