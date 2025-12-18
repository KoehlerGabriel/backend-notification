# frozen_string_literal: true

require "rails_helper"

RSpec.describe "SendEmailNotification", type: :graphql do
  subject(:result) { execute_graphql(mutation, variables: variables) }

  let(:application) { create(:application) }
  let(:email_template) { create(:email_template, application: application) }
  let(:data) { result.dig("data", "sendEmailNotification") }

  let(:mutation) do
    <<~GQL
      mutation SendEmailNotification($input: SendEmailNotificationInput!) {
        sendEmailNotification(input: $input) {
          notification {
            id
            channel
            emailTemplate {
              id
            }
          }
          errors
        }
      }
    GQL
  end

  describe "sending an email notification" do
    context "with valid data" do
      let(:variables) do
        {
          input: {
            applicationId: application.id.to_s,
            emailTemplateId: email_template.id.to_s,
            recipients: [ "test@example.com" ]
          }
        }
      end

      it "returns no errors" do
        expect(data["errors"]).to be_empty
      end

      it "creates the notification" do
        subject
        expect(data["notification"]["channel"]).to eq("email")
      end

      it "persists the record" do
        expect { subject }.to change { Notification.count }.by(1)
      end

      it "creates notification histories for each recipient" do
        expect { subject }.to change { NotificationHistory.count }.by(1)
      end
    end
  end
end
