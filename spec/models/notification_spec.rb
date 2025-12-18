# frozen_string_literal: true

require "rails_helper"

RSpec.describe Notification, type: :model do
  subject(:notification) { build(:notification) }

  describe "associations" do
    it { is_expected.to belong_to(:application) }
    it { is_expected.to belong_to(:email_template).optional }
    it { is_expected.to have_many(:notification_histories).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:channel) }
    it { is_expected.to validate_presence_of(:origin) }
    it { is_expected.to validate_presence_of(:message) }

    context "when web_push channel" do
      it { is_expected.to validate_presence_of(:title) }
    end

    context "when email channel" do
      let(:notification) { build(:notification, :email) }

      it "requires email_template_id" do
        notification.email_template_id = nil
        expect(notification).not_to be_valid
      end
    end
  end

  describe "enums" do
    it { is_expected.to define_enum_for(:channel).with_values(web_push: 0, email: 1, sms: 2) }
    it { is_expected.to define_enum_for(:origin).with_values(api: 0, platform: 1) }
  end
end
