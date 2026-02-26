# frozen_string_literal: true

require "test_helper"

describe 'posts.operations.create', :feature do
  context 'when called' do
    it 'returns_success' do
      initial_post_count = count(:posts)

      result = subject.call
      _(result).must_equal Success("Created!")
      _(count(:posts)).must_equal initial_post_count + 1
      _(relation(:posts).last[:title]).must_equal 'My beautiful title'
    end
  end
end
