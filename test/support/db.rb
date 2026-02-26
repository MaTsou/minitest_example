# frozen_string_literal: true

require_relative "features"
require_relative "db/cleaning"

module TestSupport
  module DB
    def self.included(mod)
      mod.include DB::Cleaning
    end

    # Add helper methods to be used by DB tests here.
    def relation(table_name)
      app["relations.#{table_name}"]
    end

    def count(table_name)
      relation(table_name)&.count || 0
    end
  end
end

class FeatureTest
  include TestSupport::DB
end
