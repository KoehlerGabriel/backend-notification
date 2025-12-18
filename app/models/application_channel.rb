# frozen_string_literal: true

class ApplicationChannel < ApplicationRecord
  belongs_to :application

  enum :channel, %i[web_push email sms]

  validates :channel, presence: true
  validates :channel, uniqueness: { scope: :application_id }
end
