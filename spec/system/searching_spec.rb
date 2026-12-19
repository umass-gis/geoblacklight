# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Searching' do
  before do
    article = JSON.parse(file_fixture('image.json').read)
    Blacklight.default_index.connection.tap do |conn|
      conn.add [article]
      conn.commit
    end
    visit '/'
    fill_in 'Search %{application_name}', with: 'Test Image'
    click_on 'Go'
    click_on 'Test Image'
  end

  it 'provides document details' do
    expect(page).to have_css('h2', text: 'Test Image').and have_text('This is a test page for a test geotagged image')
  end
end
