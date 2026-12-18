# frozen_string_literal: true

require 'spec_helper'
ENV['RAILS_ENV'] ||= 'test'
require_relative '../config/environment'
abort('The Rails environment is running in production mode!') if Rails.env.production?
require 'rspec/rails'

Rails.root.glob('spec/support/**/*.rb').sort_by(&:to_s).each { |f| require f }

begin
  ActiveRecord::Migration.maintain_test_schema!
rescue ActiveRecord::PendingMigrationError => e
  abort e.to_s.strip
end

RSpec.configure do |config|
  config.fixture_paths = [Rails.root.join('spec/fixtures')]
  config.use_transactional_fixtures = true
  config.infer_spec_type_from_file_location!
  config.filter_rails_from_backtrace!

  config.before :each, type: :system do
    driven_by :rack_test
  end

  config.before :each, :js, type: :system do
    driven_by :selenium, using: :headless_chrome
  end
end

RSpec.configure do |config|
  solr = nil

  config.before(:suite) do
    solr = SolrWrapper::Instance.new
    solr.start
    solr.create(solr.config.collection_options)
  end

  config.before do
    Blacklight.default_index.connection.tap do |conn|
      conn.delete_by_query('*:*')
      conn.commit
    end
  end

  at_exit do
    next if solr.nil?

    solr.delete(solr.config.collection_options[:name])
    solr.stop
  end
end
