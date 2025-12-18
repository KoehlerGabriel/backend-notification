require "rails_helper"

RSpec.describe ApplicationChannel, type: :model do
  subject(:application_channel) { build(:application_channel) }

  describe "associations" do
    it { is_expected.to belong_to(:application) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:channel) }

    it "validates uniqueness of channel scoped to application_id" do
      application = create(:application)
      create(:application_channel, application: application, channel: :web_push)

      duplicate = build(:application_channel, application: application, channel: :web_push)
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:channel]).to include("has already been taken")
    end

    it "allows same channel for different applications" do
      application1 = create(:application)
      application2 = create(:application)

      create(:application_channel, application: application1, channel: :web_push)
      duplicate = build(:application_channel, application: application2, channel: :web_push)

      expect(duplicate).to be_valid
    end

    it "validates that channel is a valid enum value" do
      expect(ApplicationChannel.channels.keys).to contain_exactly("web_push", "email", "sms")
    end
  end
end
