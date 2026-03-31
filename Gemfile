source "https://rubygems.org"

# Cron job gem
gem "whenever", require: false

# Rails
gem "rails", "~> 8.1.3"

# Asset pipeline
gem "propshaft"

# PostgreSQL database
gem "pg"

# Web server
gem "puma", ">= 5.0"

# JavaScript
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"

# JSON builder
gem "jbuilder"

# Windows timezone support
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Background and cache
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Performance
gem "bootsnap", require: false

# Deployment
gem "kamal", require: false
gem "thruster", require: false

# Image processing
gem "image_processing", "~> 1.2"

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "bundler-audit", require: false
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
  gem "letter_opener"   # ← moved here
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end
