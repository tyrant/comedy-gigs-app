# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Resetting the browser between specs', type: :system, js: true do
  before do
    visit root_path
    page.execute_script("localStorage.setItem('leftover', 'yes'); document.cookie = 'leftover=yes'")
    Capybara.reset_sessions!
    visit root_path
  end

  it 'clears local storage' do
    expect(page.evaluate_script("localStorage.getItem('leftover')")).to be_nil
  end

  it 'clears cookies' do
    expect(page.evaluate_script('document.cookie')).to_not include 'leftover'
  end
end
