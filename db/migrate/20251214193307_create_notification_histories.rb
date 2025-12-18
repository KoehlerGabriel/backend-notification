# frozen_string_literal: true

class CreateNotificationHistories < ActiveRecord::Migration[8.1]
  def change
    create_table :notification_histories do |t|
      t.references :notification, null: false, foreign_key: true
      t.string :recipient, null: false
      t.datetime :sent_at
      t.datetime :received_at
      t.datetime :read_at
      t.integer :status, null: false, default: 0
      t.jsonb :metadata, default: {}

      t.timestamps
    end

    add_index :notification_histories, [ :notification_id, :created_at ]
    add_index :notification_histories, [ :recipient, :created_at ]
    add_index :notification_histories, [ :status, :created_at ]
  end
end
