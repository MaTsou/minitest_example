# frozen_string_literal: true

module MinitestExample
  module Posts
    module Operations
      class Create < MinitestExample::Operation
        include Deps['repos.post_repo']

        def call
          post_repo.create(title: 'My beautiful title', published_at: Time.now)
          "Created!"
        end
      end
    end
  end
end
