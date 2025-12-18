# frozen_string_literal: true

require "rails_helper"

RSpec.describe "SendWebPushNotification", type: :graphql do
  subject(:result) { execute_graphql(mutation, variables: variables) }

  let(:application) { create(:application) }
  let(:data) { result.dig("data", "sendWebPushNotification") }

  let(:mutation) do
    <<~GQL
      mutation SendWebPushNotification($input: SendWebPushNotificationInput!) {
        sendWebPushNotification(input: $input) {
          notification {
            id
            channel
            title
            message
          }
          errors
        }
      }
    GQL
  end

  describe "sending a web push notification" do
    context "with valid data" do
      let(:variables) do
        {
          input: {
            applicationId: application.id.to_s,
            title: "Test Notification",
            message: "This is a test message"
          }
        }
      end

      it "returns no errors" do
        expect(data["errors"]).to be_empty
      end

      it "creates the notification" do
        expect(data["notification"]["title"]).to eq("Test Notification")
        expect(data["notification"]["channel"]).to eq("web_push")
      end

      it "persists the record" do
        expect { subject }.to change { Notification.count }.by(1)
      end
    end

    context "without title" do
      let(:variables) do
        {
          input: {
            applicationId: application.id.to_s,
            message: "This is a test message"
          }
        }
      end

      it "returns errors" do
        expect(data["errors"]).not_to be_empty
      end
    end
  end
end
