# frozen_string_literal: true

require "rails_helper"

RSpec.describe WebPushSubscription, type: :model do
  subject(:web_push_subscription) { build(:web_push_subscription) }

  describe "associations" do
    it { is_expected.to belong_to(:application) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:endpoint) }
    it { is_expected.to validate_presence_of(:p256dh) }
    it { is_expected.to validate_presence_of(:auth) }
    it { is_expected.to validate_uniqueness_of(:endpoint).scoped_to(:application_id) }
  end
end
