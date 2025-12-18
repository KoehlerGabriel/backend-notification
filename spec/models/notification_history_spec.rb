# frozen_string_literal: true

require "rails_helper"

RSpec.describe NotificationHistory, type: :model do
  subject(:notification_history) { build(:notification_history) }

  describe "associations" do
    it { is_expected.to belong_to(:notification) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:recipient) }
    it { is_expected.to validate_presence_of(:status) }
  end

  describe "enums" do
    it {
      is_expected.to define_enum_for(:status).with_values(
        pending: 0, sent: 1, received: 2, read: 3, failed: 4
      )
    }
  end

  describe "scopes" do
    let!(:web_push_notification) { create(:notification, channel: :web_push) }
    let!(:email_notification) { create(:notification, :email) }
    let!(:web_push_history) { create(:notification_history, notification: web_push_notification) }
    let!(:email_history) { create(:notification_history, notification: email_notification) }

    it "filters by channel" do
      expect(described_class.by_channel("web_push")).to include(web_push_history)
      expect(described_class.by_channel("web_push")).not_to include(email_history)
    end

    it "filters by origin" do
      api_notification = create(:notification, :api_origin)
      api_history = create(:notification_history, notification: api_notification)

      expect(described_class.by_origin("api")).to include(api_history)
      expect(described_class.by_origin("api")).not_to include(web_push_history)
    end

    it "filters by date range" do
      old_history = create(:notification_history, created_at: 2.days.ago)
      new_history = create(:notification_history, created_at: Time.current)

      result = described_class.by_date_range(1.day.ago, Time.current)
      expect(result).to include(new_history)
      expect(result).not_to include(old_history)
    end
  end
end
