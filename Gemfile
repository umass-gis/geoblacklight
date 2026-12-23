# frozen_string_literal: true

source 'https://rubygems.org'

ruby '3.3.14'

gem 'blacklight'
gem 'blacklight_range_limit'
gem 'bootsnap', require: false
gem 'bootstrap', '~> 4.6.0'
gem 'devise'
gem 'devise-guests'
gem 'dotenv-rails'
gem 'geoblacklight', '~> 4.5.0'
gem 'image_processing'
gem 'jbuilder'
gem 'jquery-rails'
gem 'json', '< 3'
gem 'puma'
gem 'rails', '~> 8.1.0'
gem 'rsolr'
gem 'ruby-vips'
gem 'sass-rails'
gem 'sprockets'
gem 'sqlite3'
gem 'twitter-typeahead-rails', '0.11.1.pre.corejavascript'
gem 'vite_rails'

group :production do
  gem 'solid_queue'
  gem 'thruster'
end

group :development do
  gem 'brakeman', require: false
  gem 'listen'
  gem 'rack-mini-profiler'
  gem 'rubocop', require: false
  gem 'rubocop-capybara', require: false
  gem 'rubocop-performance', require: false
  gem 'rubocop-rails', require: false
  gem 'rubocop-rake', require: false
  gem 'rubocop-rspec', require: false
  gem 'rubocop-rspec_rails', require: false
  gem 'web-console'
end

group :development, :test do
  gem 'debug', platforms: %i[mri windows], require: 'debug/prelude'
  gem 'rspec-rails'
  gem 'solr_wrapper'
end

group :test do
  gem 'capybara'
  gem 'selenium-webdriver'
  gem 'simplecov', require: false
end
