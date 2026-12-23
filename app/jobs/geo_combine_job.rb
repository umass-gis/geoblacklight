# frozen_string_literal: true

require 'geo_combine/harvester'
require 'geo_combine/indexer'
require 'geo_combine/withdrawals'

class GeoCombineJob < ApplicationJob
  def perform
    ogm_path = Rails.root.join('tmp/opengeometadata')
    harvester = GeoCombine::Harvester.new(ogm_path:)
    indexer = GeoCombine::Indexer.new
    withdrawls = GeoCombine::Withdrawals.new(ogm_path:)

    harvester.pull('edu.harvard') # TODO: Update to UMass when ready.
    indexer.index(harvester.docs_to_index)
    withdrawls.apply(harvester:, indexer:)
  end
end
