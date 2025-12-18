# frozen_string_literal: true

require "rails_helper"

RSpec.describe SmsConfiguration, type: :model do
  subject(:config) { build(:sms_configuration) }

  describe "associations" do
    it { is_expected.to belong_to(:application) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:provider) }
  end
end
