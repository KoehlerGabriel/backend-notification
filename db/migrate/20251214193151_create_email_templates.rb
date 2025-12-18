# frozen_string_literal: true

class CreateEmailTemplates < ActiveRecord::Migration[8.1]
  def change
    create_table :email_templates do |t|
      t.references :application, null: false, foreign_key: true
      t.string :name, null: false
      t.text :content

      t.timestamps
    end

    add_index :email_templates, [ :application_id, :name ], unique: true
  end
end
