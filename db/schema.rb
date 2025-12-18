# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_12_14_193307) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "application_channels", force: :cascade do |t|
    t.bigint "application_id", null: false
    t.string "channel", null: false
    t.datetime "created_at", null: false
    t.boolean "enabled", default: true, null: false
    t.datetime "updated_at", null: false
    t.index ["application_id", "channel"], name: "index_application_channels_on_application_id_and_channel", unique: true
    t.index ["application_id"], name: "index_application_channels_on_application_id"
  end

  create_table "applications", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
  end

  create_table "email_configurations", force: :cascade do |t|
    t.bigint "application_id", null: false
    t.datetime "created_at", null: false
    t.string "sender_email", null: false
    t.string "sender_name"
    t.string "smtp_host", null: false
    t.string "smtp_login", null: false
    t.string "smtp_password", null: false
    t.integer "smtp_port", null: false
    t.datetime "updated_at", null: false
    t.index ["application_id"], name: "index_email_configurations_on_application_id"
  end

  create_table "email_templates", force: :cascade do |t|
    t.bigint "application_id", null: false
    t.text "content"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["application_id", "name"], name: "index_email_templates_on_application_id_and_name", unique: true
    t.index ["application_id"], name: "index_email_templates_on_application_id"
  end

  create_table "notification_histories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.jsonb "metadata", default: {}
    t.bigint "notification_id", null: false
    t.datetime "read_at"
    t.datetime "received_at"
    t.string "recipient", null: false
    t.datetime "sent_at"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["notification_id", "created_at"], name: "index_notification_histories_on_notification_id_and_created_at"
    t.index ["notification_id"], name: "index_notification_histories_on_notification_id"
    t.index ["recipient", "created_at"], name: "index_notification_histories_on_recipient_and_created_at"
    t.index ["status", "created_at"], name: "index_notification_histories_on_status_and_created_at"
  end

  create_table "notifications", force: :cascade do |t|
    t.bigint "application_id", null: false
    t.integer "channel", null: false
    t.datetime "created_at", null: false
    t.bigint "email_template_id"
    t.string "icon_url"
    t.string "link_url"
    t.text "message"
    t.jsonb "metadata"
    t.integer "origin", null: false
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["application_id", "created_at"], name: "index_notifications_on_application_id_and_created_at"
    t.index ["application_id"], name: "index_notifications_on_application_id"
    t.index ["channel", "created_at"], name: "index_notifications_on_channel_and_created_at"
    t.index ["email_template_id"], name: "index_notifications_on_email_template_id"
    t.index ["origin", "created_at"], name: "index_notifications_on_origin_and_created_at"
  end

  create_table "sms_configurations", force: :cascade do |t|
    t.bigint "application_id", null: false
    t.datetime "created_at", null: false
    t.string "login"
    t.string "password"
    t.string "provider", null: false
    t.datetime "updated_at", null: false
    t.index ["application_id"], name: "index_sms_configurations_on_application_id"
  end

  create_table "web_push_configurations", force: :cascade do |t|
    t.string "allow_button_text", null: false
    t.bigint "application_id", null: false
    t.datetime "created_at", null: false
    t.string "deny_button_text", null: false
    t.string "icon_url"
    t.text "permission_message", null: false
    t.string "site_name", null: false
    t.string "site_url", null: false
    t.datetime "updated_at", null: false
    t.boolean "welcome_link_enabled", default: false, null: false
    t.string "welcome_link_url"
    t.text "welcome_message"
    t.string "welcome_title"
    t.index ["application_id"], name: "index_web_push_configurations_on_application_id"
  end

  create_table "web_push_subscriptions", force: :cascade do |t|
    t.bigint "application_id", null: false
    t.string "auth", null: false
    t.datetime "created_at", null: false
    t.string "endpoint", null: false
    t.string "p256dh", null: false
    t.datetime "updated_at", null: false
    t.index ["application_id", "endpoint"], name: "index_web_push_subscriptions_on_application_id_and_endpoint", unique: true
    t.index ["application_id"], name: "index_web_push_subscriptions_on_application_id"
  end

  add_foreign_key "application_channels", "applications"
  add_foreign_key "email_configurations", "applications"
  add_foreign_key "email_templates", "applications"
  add_foreign_key "notification_histories", "notifications"
  add_foreign_key "notifications", "applications"
  add_foreign_key "notifications", "email_templates"
  add_foreign_key "sms_configurations", "applications"
  add_foreign_key "web_push_configurations", "applications"
  add_foreign_key "web_push_subscriptions", "applications"
end
