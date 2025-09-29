source "https://rubygems.org"

ruby "3.4.2"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false
# Authentication solution for Rails
gem "devise"
# Build JSON APIs with ease
gem "jbuilder"
# JavaScript with ESM import maps
gem "importmap-rails"
# OAuth authentication
gem "omniauth"
# Google OAuth2 strategy for OmniAuth
gem "omniauth-google-oauth2"
# CSRF protection for OmniAuth
gem "omniauth-rails_csrf_protection"
# PostgreSQL database adapter
gem "pg", "~> 1.1"
# Puma web server
gem "puma", ">= 5.0"
# Rails framework
gem "rails", "~> 8.0.2"
# Rails internationalization
gem "rails-i18n", "~> 8.0"
# Redis client for Ruby
gem "redis", "~> 5.0"
# Background job processing using Redis
gem "sidekiq", "~> 8.0"
# Database-backed adapter for Rails.cache
gem "solid_cache"
# Database-backed adapter for Action Cable
gem "solid_cable"
# Database-backed adapter for Active Job
gem "solid_queue"
# Asset pipeline using Sprockets
gem "sprockets-rails"
# Hotwire's modest JavaScript framework
gem "stimulus-rails"
# Tailwind CSS framework
gem "tailwindcss-rails"
# Add HTTP asset caching/compression to Puma
gem "thruster", require: false
# Windows timezone data
gem "tzinfo-data", platforms: %i[ windows jruby ]
# Hotwire's SPA-like page accelerator
gem "turbo-rails"

group :development, :test do
  # Static analysis for security vulnerabilities
  gem "brakeman", require: false
  # Debugging tool for Rails applications
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  # Factory Bot for test data generation
  gem "factory_bot_rails"
  # Fake data generator for tests
  gem "faker"
  # RSpec testing framework for Rails
  gem "rspec-rails"
  # Omakase Ruby styling
  gem "rubocop-rails-omakase", require: false
  # Matchers for RSpec testing
  gem "shoulda-matchers"
end

group :development do
  # Console on exceptions pages
  gem "web-console"
end

group :test do
  # Integration testing for Rack applications
  gem "capybara"
  # Database cleaner for tests
  gem "database_cleaner-active_record"
  # WebDriver for browser automation
  gem "selenium-webdriver"
end
