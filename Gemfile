# frozen_string_literal: true

source 'https://rubygems.org'

ruby file: '.ruby-version'

gem 'blacklight'
gem 'blacklight_range_limit'
gem 'bootsnap', require: false
gem 'bootstrap', '~> 4.6.0'
gem 'devise'
gem 'devise-guests'
gem 'dotenv-rails'
gem 'geoblacklight', '~> 4.5.0'
gem 'jbuilder'
gem 'jquery-rails'
gem 'json', '< 3'
gem 'puma'
gem 'rails', '~> 8.0.0'
gem 'rsolr'
gem 'sass-rails'
gem 'sprockets'
gem 'trilogy'
gem 'turbolinks', '~> 5.2.0'
gem 'twitter-typeahead-rails', '0.11.1.pre.corejavascript'
gem 'vite_rails', '~> 3.0'
gem 'webpacker', '~> 5.0'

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
