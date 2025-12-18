# frozen_string_literal: true

class CreateApplications < ActiveRecord::Migration[8.1]
  def change
    create_table(:applications) do |t|
      t.string(:name, null: false)

      t.timestamps
    end
  end
end
