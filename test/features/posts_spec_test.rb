# frozen_string_literal: true

require "test_helper"

describe 'posts', :feature do
  it 'displays_posts_index_page' do
    relation = Hanami.app["relations.posts"]
    relation.insert(title: "Together breakfast", published_at: Time.local(2026,2,20,16,15))

    visit "/posts"

    _(page.status_code).must_equal 200
    assert_selector "h1", text: "MinitestExample::Views::Posts::Index"
    assert_selector "div.post", text: "Together breakfast"
  end

  # Add another test to demonstrate database cleaning
  it 'test_displays_posts_index_page_2' do
    relation = Hanami.app["relations.posts"]
    relation.insert(title: "Tiger Millionaire", published_at: Time.local(2026,2,20,16,15))

    visit "/posts"

    _(page.status_code).must_equal 200
    assert_selector "h1", text: "MinitestExample::Views::Posts::Index"
    assert_selector "div.post", text: "Tiger Millionaire"
  end
end

