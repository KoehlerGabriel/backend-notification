# frozen_string_literal: true

require "rails_helper"

RSpec.describe WebPushConfiguration, type: :model do
  subject(:config) { build(:web_push_configuration) }

  describe "associations" do
    it { is_expected.to belong_to(:application) }
  end

  describe "validations" do
    it { should validate_presence_of(:site_name) }
    it { should validate_presence_of(:site_url) }
    it { should validate_presence_of(:permission_message) }
    it { should validate_presence_of(:allow_button_text) }
    it { should validate_presence_of(:deny_button_text) }
    it { should validate_inclusion_of(:welcome_link_enabled).in_array([ true, false ]) }
  end
end
