# frozen_string_literal: true

class CreateEmailConfigurations < ActiveRecord::Migration[8.1]
  def change
    create_table(:email_configurations) do |t|
      t.references(:application, null: false, foreign_key: true)
      t.string(:smtp_host, null: false)
      t.integer(:smtp_port, null: false)
      t.string(:smtp_login, null: false)
      t.string(:smtp_password, null: false)
      t.string(:sender_name)
      t.string(:sender_email, null: false)

      t.timestamps
    end
  end
end
