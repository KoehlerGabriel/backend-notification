# frozen_string_literal: true

require "rails_helper"

RSpec.describe EmailConfiguration, type: :model do
  subject(:config) { build(:email_configuration) }

  describe "associations" do
    it { is_expected.to belong_to(:application) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:smtp_host) }
    it { is_expected.to validate_presence_of(:smtp_port) }
    it { is_expected.to validate_presence_of(:smtp_login) }
    it { is_expected.to validate_presence_of(:smtp_password) }
    it { is_expected.to validate_presence_of(:sender_email) }
  end
end
