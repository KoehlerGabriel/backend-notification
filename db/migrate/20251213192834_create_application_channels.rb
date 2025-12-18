# frozen_string_literal: true

class CreateApplicationChannels < ActiveRecord::Migration[8.1]
  def change
    create_table(:application_channels) do |t|
      t.references(:application, null: false, foreign_key: true)
      t.string(:channel, null: false)
      t.boolean(:enabled, null: false, default: true)

      t.timestamps

      t.index([ :application_id, :channel ], unique: true)
    end
  end
end
