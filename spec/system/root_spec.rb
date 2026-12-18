# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Root' do
  before { visit '/' }

  it 'renders something' do
    expect(page).to have_css('html')
  end
end
