# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Searching' do
  before do
    article = JSON.parse(file_fixture('umass_documents/umass-luna1.json').read)
    Blacklight.default_index.connection.tap do |conn|
      conn.add [article]
      conn.commit
    end
    visit '/'
    fill_in 'Search %{application_name}', with: 'LUNA TEST'
    click_on 'Go'
    click_on 'LUNA TEST'
  end

  it 'works' do
    expect(page).to have_css('h2', text: 'LUNA TEST').and have_text('This is a test page for a test geotagged image')
  end
end
