# frozen_string_literal: true

class CreateNotifications < ActiveRecord::Migration[8.1]
  def change
    create_table :notifications do |t|
      t.references :application, null: false, foreign_key: true
      t.integer :channel, null: false
      t.integer :origin, null: false
      t.string :title
      t.text :message
      t.string :link_url
      t.string :icon_url
      t.references :email_template, null: true, foreign_key: true
      t.jsonb :metadata

      t.timestamps
    end

    add_index :notifications, [ :application_id, :created_at ]
    add_index :notifications, [ :channel, :created_at ]
    add_index :notifications, [ :origin, :created_at ]
  end
end
