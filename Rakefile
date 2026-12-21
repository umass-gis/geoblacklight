# frozen_string_literal: true

require_relative 'config/application'

Rails.application.load_tasks

namespace :geoblacklight do
  namespace :solr do
    # Override the geoblacklight:server seed task to index remote documents.
    Rake::Task['geoblacklight:solr:seed'].clear
    desc 'Put sample data into solr'
    task seed: :environment do
      Rake::Task['geoblacklight:index:seed'].invoke('remote')
    end
  end
end
