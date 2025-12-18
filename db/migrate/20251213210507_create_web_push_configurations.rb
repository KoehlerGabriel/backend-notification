# frozen_string_literal: true

class CreateWebPushConfigurations < ActiveRecord::Migration[8.1]
  def change
    create_table(:web_push_configurations) do |t|
      t.references(:application, null: false, foreign_key: true)
      t.string(:site_name, null: false)
      t.string(:site_url, null: false)
      t.string(:icon_url)

      t.text(:permission_message, null: false)
      t.string(:allow_button_text, null: false)
      t.string(:deny_button_text, null: false)

      t.string(:welcome_title)
      t.text(:welcome_message)
      t.boolean(:welcome_link_enabled, null: false, default: false)
      t.string(:welcome_link_url)

      t.timestamps
    end
  end
end
