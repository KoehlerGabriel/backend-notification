require "rails_helper"

RSpec.describe Application, type: :model do
  subject(:application) { build(:application) }

  describe "associations" do
    it { is_expected.to have_many(:application_channels).dependent(:destroy) }
    it { is_expected.to have_one(:web_push_configuration).dependent(:destroy) }
    it { is_expected.to have_one(:email_configuration).dependent(:destroy) }
    it { is_expected.to have_one(:sms_configuration).dependent(:destroy) }
    it { is_expected.to have_many(:email_templates).dependent(:destroy) }
    it { is_expected.to have_many(:web_push_subscriptions).dependent(:destroy) }
    it { is_expected.to have_many(:notifications).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:name) }
  end
end
