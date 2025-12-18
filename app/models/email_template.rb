# frozen_string_literal: true

class EmailTemplate < ApplicationRecord
  belongs_to :application
  has_one_attached :html_file

  validates :name, presence: true, uniqueness: { scope: :application_id }, length: { maximum: 255 }
  validates :content, length: { maximum: 50_000 }, allow_blank: true

  validate :content_or_html_file_present

  private

  def content_or_html_file_present
    return if content.present? || html_file.attached?

    errors.add(:base, "Content ou html_file deve estar presente")
  end
end
