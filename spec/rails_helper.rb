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
    solr = Process.spawn(Rails.root.join('bin/solr').to_s,
                         out: Rails.root.join('log/test.log').to_s,
                         err: %i[child out])

    ready = 60.times.any? do |attempt|
      sleep 1 unless attempt.zero?
      raise 'bin/solr exited before Solr was ready' if Process.wait(solr, Process::WNOHANG)

      Blacklight.default_index.ping
    rescue StandardError
      # ignored
    end
    raise 'Timed out waiting for Solr core' unless ready
  end

  config.before do
    Blacklight.default_index.connection.tap do |conn|
      conn.delete_by_query('*:*')
      conn.commit
    end
  end

  at_exit do
    next if solr.nil?

    Process.kill('TERM', solr)
    Process.wait(solr)
  rescue Errno::ESRCH, Errno::ECHILD
    # Already exited
  end
end
