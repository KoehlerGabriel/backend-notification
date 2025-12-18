# frozen_string_literal: true

class CreateSmsConfigurations < ActiveRecord::Migration[8.1]
  def change
    create_table(:sms_configurations) do |t|
      t.references(:application, null: false, foreign_key: true)
      t.string(:provider, null: false)
      t.string(:login)
      t.string(:password)

      t.timestamps
    end
  end
end
