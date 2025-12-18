# frozen_string_literal: true

require "rails_helper"

RSpec.describe EmailTemplate, type: :model do
  subject(:email_template) { build(:email_template) }

  describe "associations" do
    it { is_expected.to belong_to(:application) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_uniqueness_of(:name).scoped_to(:application_id) }
  end

  describe "validates content or html_file" do
    it "requires content or html_file" do
      template = build(:email_template, content: nil)
      expect(template).not_to be_valid
    end

    it "is valid with content" do
      template = build(:email_template, content: "<html>Test</html>")
      expect(template).to be_valid
    end
  end
end
