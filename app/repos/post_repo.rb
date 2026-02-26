# frozen_string_literal: true

module MinitestExample
  module Repos
    class PostRepo < MinitestExample::DB::Repo
      commands :create

      def all
        posts.to_a
      end
    end
  end
end
