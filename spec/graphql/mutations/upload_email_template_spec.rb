# frozen_string_literal: true

require "rails_helper"

RSpec.describe "UploadEmailTemplate", type: :graphql do
  subject(:result) { execute_graphql(mutation, variables: variables) }

  let(:application) { create(:application) }
  let(:data) { result.dig("data", "uploadEmailTemplate") }

  let(:mutation) do
    <<~GQL
      mutation UploadEmailTemplate($input: UploadEmailTemplateInput!) {
        uploadEmailTemplate(input: $input) {
          emailTemplate {
            id
            name
            content
          }
          errors
        }
      }
    GQL
  end

  describe "uploading an email template" do
    context "with valid data" do
      let(:variables) do
        {
          input: {
            applicationId: application.id.to_s,
            name: "Welcome Email",
            content: "<html><body>Welcome!</body></html>"
          }
        }
      end

      it "returns no errors" do
        expect(data["errors"]).to be_empty
      end

      it "creates the email template" do
        expect(data["emailTemplate"]["name"]).to eq("Welcome Email")
      end

      it "persists the record" do
        expect { subject }.to change { EmailTemplate.count }.by(1)
      end
    end

    context "with duplicate name" do
      let!(:existing_template) { create(:email_template, application: application, name: "Welcome Email") }

      let(:variables) do
        {
          input: {
            applicationId: application.id.to_s,
            name: "Welcome Email",
            content: "<html><body>Welcome!</body></html>"
          }
        }
      end

      it "returns errors" do
        expect(data["errors"]).not_to be_empty
      end

      it "does not persist the record" do
        expect { subject }.not_to change { EmailTemplate.count }
      end
    end
  end
end
