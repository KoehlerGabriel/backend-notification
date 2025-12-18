# frozen_string_literal: true

module Validatable
  extend ActiveSupport::Concern

  private

  def valid_email?(email)
    return false if email.blank?

    email.match?(/\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i)
  end

  def valid_url?(url)
    return false if url.blank?

    uri = URI.parse(url)
    uri.is_a?(URI::HTTP) || uri.is_a?(URI::HTTPS)
  rescue URI::InvalidURIError
    false
  end

  def valid_hostname?(hostname)
    return false if hostname.blank?

    hostname.match?(/\A([a-z0-9]([a-z0-9\-]{0,61}[a-z0-9])?\.)+[a-z]{2,}\z/i) ||
      hostname.match?(/\A(\d{1,3}\.){3}\d{1,3}\z/) ||
      hostname == "localhost"
  end

  def valid_phone?(phone)
    return false if phone.blank?

    cleaned = phone.gsub(/\D/, "")
    cleaned.length.between?(10, 15)
  end
end
