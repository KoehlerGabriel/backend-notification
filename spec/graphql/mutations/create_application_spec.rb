# frozen_string_literal: true

require "rails_helper"

RSpec.describe "CreateApplication", type: :graphql do
  subject(:result) { execute_graphql(mutation, variables: variables) }

  let(:data) { result.dig("data", "createApplication") }

  let(:mutation) do
    <<~GQL
      mutation CreateApplication($input: CreateApplicationInput!) {
        createApplication(input: $input) {
          application {
            id
            name
          }
          errors
        }
      }
    GQL
  end


  describe "creating a new application" do
    context "with two channels specified" do
      let(:variables) do
        {
          input: {
            name: "Test Application",
            channels: [
              { channel: "email", enabled: true },
              { channel: "web_push", enabled: true }
            ]
          }
        }
      end

      it "returns no errors" do
        expect(data["errors"]).to be_empty
      end

      it "creates the application" do
        expect(data["application"]["name"]).to eq("Test Application")
      end

      it "persists the record" do
        expect { subject }.to change { Application.count }.by(1)
      end

      it "creates nested application_channels" do
        expect { subject }.to change { ApplicationChannel.count }.by(2)
      end
    end

    context "without channels specified" do
      let(:variables) do
        {
          input: {
            name: "Test Application"
          }
        }
      end

      it "returns error" do
        expect(result["errors"]).not_to be_empty
      end

      it "dont persists the record" do
        expect { subject }.not_to change { Application.count }
      end

      it "dont create application_channels nested" do
        expect { subject }.not_to change { ApplicationChannel.count }
      end
    end
  end
end
