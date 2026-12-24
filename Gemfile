source 'https://rubygems.org'

git_source(:github) { |name| "https://github.com/#{name}.git" }

ruby '~> 4.0.10'

gem 'rails', '~> 8.1.4.1'
gem 'websocket-extensions', '~> 0.2.0'

# SSL redirect
gem 'rack-ssl-enforcer'

# PostgreSQL & data import
gem 'pg'
gem 'activerecord-import'

# Track Changes - Latest Git version supports Rails 8
gem 'paper_trail', github: 'paper-trail-gem/paper_trail', branch: 'master'

# Assets & Templates
gem 'sprockets', '~> 4.2.1'
gem 'sprockets-rails', '>= 3.4.2'
gem 'slim-rails', '~> 3.6.2'
gem 'coffee-rails', '~> 5.0'
gem 'jquery-rails', '~> 4.6.0'
gem 'jquery-ui-rails', '~> 8.0'
gem 'bootstrap-sass', '~> 3.4'
gem 'govuk_frontend_toolkit', '~> 3.1.0'
gem 'govuk_template', '0.12.0'
gem "terser", "~> 1.1"
gem 'js_cookie_rails', '2.1.4'
gem 'ckeditor5'
gem "shakapacker", "~> 10.3"

# Autolinking in admin mass user mailer
gem 'rails_autolink'

# Decorators & Exposing named methods
gem 'draper', '~> 4.0'
gem 'decent_exposure'
gem 'decent_decoration'

gem 'hashie', '~> 3.5'

# Rails 4 Responders
gem 'responders', '~> 3.1.0'

# Rails 4 sanitizer
gem 'rails-html-sanitizer', '~> 1.7.2'

# JSON
gem 'json', '~> 2.7.1'
# Use a compatible version of jbuilder for Rails 8
gem 'jbuilder', '~> 2.7.0', require: false

# Alternative JSON renderer for Rails 8
gem 'oj'

gem 'gon', '>= 6.4.0'

# User authentication & authorization
gem 'devise', '~> 5.0.4'
gem 'devise-authy', '>= 1.10.0'
gem 'pundit', '~> 2.3.1'
gem 'devise_zxcvbn', '>= 4.4.1'
gem 'devise-security', github: "devise-security/devise-security", ref: "699b9fafa69abe2d28bf97ea6254e74d3c2473f7"

# GOV.UK Notify support (for mailers)
gem 'mail-notify', '~> 2.1'

# Pagenation
gem 'kaminari'

# step-by-step wizard
gem 'wicked', '~> 2.0.0'

# Statemachine
gem 'statesman', '~> 11.0'

# Form & Data helpers
gem 'simple_form', '~> 5.3.0'
gem 'country_select', '~> 8.0.2'
gem 'email_validator'
gem 'enumerize'

# PDF generation
gem 'prawn', '2.4.0' # fix to 2.4.0 until https://github.com/prawnpdf/prawn/issues/1346 is resolved
gem 'ttfunk', '~> 1.7.0' # specify prawn dependency version until https://github.com/prawnpdf/prawn/issues/1346 is resolved
gem 'prawn-table'
gem 'nokogiri', '~> 1.19'

# Uploads
gem 'carrierwave', '~> 3.1.5'
gem 'google-cloud-storage', '~> 1.34.1'
gem 'carrierwave-google-storage', github: 'metaware/carrierwave-google-storage', ref: '2b55cb40a602177242d09e5a65744982d568d2d8'
gem 'vigilion', '~> 1.0.4', github: 'vigilion/vigilion-ruby', ref: '7d6a7e5'
gem 'vigilion-rails', '~> 2.1.0'

# Background jobs
gem 'sidekiq', '~> 7.2.4'
gem 'sidekiq-cron', "~> 2.4.0"
gem 'fugit', '~> 1.11.1'

# CORS configuration
gem 'rack', '~> 2.2.26'
gem 'rack-cors', '~> 2.0.1'

# Redis
gem 'hiredis'
gem 'redis', '~> 5.1.0'
gem 'connection_pool', '~> 2.5' # Sidekiq 7.2's scheduler crashes on 3.x

# We use it for communicating with api.debounce.io
gem 'rest-client'

# We are using Pusher with Poxa server
# for collaborators application edit stuff
#
gem 'pusher', '~> 2.0.3'

# Text Search
gem 'pg_search', "~> 2.3.6"

# No longer bundled with Ruby
gem 'csv'
gem 'ostruct'

# YAML/Hash loading
gem 'active_hash'
gem 'virtus'
gem 'nilify_blanks'

# We use it for sending API requests to Sendgrid in
# AdvancedEmailValidator
gem 'curb', '~> 1.0.5'

# Web server
gem 'puma', '~> 7.2.3'

# Performance & Error reporting
gem 'appsignal', '~> 5.0', '>= 5.0.8'
gem 'web-console', '~> 4.2.1'

# Log formatting
gem 'lograge'

# speedup server boot time
gem 'bootscale', require: false

gem 'browser', '~> 5.3.1'

# Simple colored logging
gem 'shog'

# Used to convert HTML to text, with the exception of whitelisted attributes.
# This makes it easier for us to display HTML content within PDF documents.
gem 'sanitize'

# Handle redirect
gem 'rack-canonical-host'

gem 'rails-healthcheck'

gem 'matrix', '~> 0.4.1'

gem 'rexml', '~> 3.4.2'
gem 'webrick', '~> 1.8.2'
gem 'net-imap', '~> 0.6.4'

group :development do
  gem 'letter_opener'
  gem 'rack-mini-profiler', '>= 0.10.1', require: false
  gem 'binding_of_caller'
  gem 'rubocop', '~> 1.59.0', require: false
  # When need to copy model with nested associations
  gem 'amoeba', '3.0.0'
  gem 'listen'

  # Fixes https://github.com/rails/rails/issues/26658#issuecomment-255590071
  gem 'rb-readline'
end

gem 'dotenv-rails'

group :development, :test do
  # Enviroment variables
  gem 'rspec-rails', github: "rspec/rspec-rails", branch: "main"
  gem 'rspec-github', require: false
  gem "pry-byebug"
  gem 'rails-controller-testing'
  gem "selenium-webdriver"
end

group :test do
  gem 'factory_bot_rails', '~> 6.4.0' # https://github.com/thoughtbot/factory_bot_rails/issues/433
  gem 'capybara', '~> 3.39'
  gem 'poltergeist'
  gem 'database_cleaner-active_record', '~> 2.2.0'
  gem 'launchy'
  gem 'turnip', '~> 4.4.0'
  gem 'shoulda-matchers', require: false
  gem 'pdf-inspector', require: 'pdf/inspector'
  gem 'codeclimate_circle_ci_coverage'
  gem 'rspec_junit_formatter', '~> 0.6.0'
  gem 'timecop'
  gem 'webmock', '~> 3.19.1'
  gem 'rspec-sidekiq'
end
