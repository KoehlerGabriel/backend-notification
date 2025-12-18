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


  context "creating a new application" do
    context "with no channel specified" do
      let(:variables) do
        {
          name: "Test Application",
          channels: [
            { channel: "email", enabled: true },
            { channel: "web_push", enabled: true }
          ]
        }
      end

      it "debug response" do
        puts JSON.pretty_generate(result)
      end

      it "returns no errors" do
        expect(data["errors"]).to be_empty
      end

      it "creates the application" do
        expect(data["application"]["name"]).to eq("Test Application")
      end

      it "persists the record" do
        expect(Application.count).to eq(1)
      end

      it "dont create channels nested" do
        expect(ApplicationChannel.count).to eq(0)
      end
    end
  end
end
