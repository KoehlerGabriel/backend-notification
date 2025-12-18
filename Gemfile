source "https://rubygems.org"

# Rails Core
gem "rails", "~> 8.1.1"
gem "bootsnap", require: false
gem "tzinfo-data", platforms: %i[windows jruby]

# Database
gem "pg", "~> 1.1"

# Web Server
gem "puma", ">= 5.0"
gem "thruster", require: false

# Cache, Queue & Background Jobs
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"
gem "sidekiq"
gem "redis"

# API & Documentation
gem "graphql"
gem "rack-cors"
gem "rswag-api"
gem "rswag-ui"

# Notifications
gem "web-push"

# File Processing
gem "image_processing", "~> 1.2"
gem "prawn"

# Utilities
gem "csv"

group :development, :test do
  # Debugging
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "dotenv-rails"

  # Code Quality
  gem "rubocop-rails-omakase", require: false
  gem "brakeman", require: false
  gem "bundler-audit", require: false

  # Testing
  gem "rspec-rails", "~> 7.0"
  gem "factory_bot_rails"
  gem "faker"
  gem "shoulda-matchers"

  # GraphQL Development
  gem "graphiql-rails"
end

# Deploy (optional)
gem "kamal", require: false
