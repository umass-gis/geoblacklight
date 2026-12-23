# frozen_string_literal: true

namespace :geoblacklight do
  Rake::Task['geoblacklight:server'].clear
  desc 'Run Solr and GeoBlacklight for interactive development'
  task :server, [:rails_server_args] => :environment do |_t, args|
    require 'solr_wrapper'
    SolrWrapper.wrap do |solr|
      solr.with_collection do
        puts "\nSolr server running: http://localhost:#{solr.port}/solr/#/blacklight-core"
        puts "\n^C to stop"
        puts ' '
        begin
          Rake::Task['geoblacklight:index:seed'].tap do |task|
            task.invoke
            task.reenable
            task.invoke('remote')
          end
          system "bundle exec rails s #{args[:rails_server_args]}"
        rescue Interrupt
          puts 'Shutting down...'
        end
      end
    end
  end
end
