# frozen_string_literal: true

module Mutations
  module Concerns
    module ErrorHandler
      extend ActiveSupport::Concern

      private

      def with_record_not_found_handling
        yield
      rescue ActiveRecord::RecordNotFound => e
        model_name = e.model&.underscore&.humanize || "Record"
        { errors: [ "#{model_name} not found" ] }
      end
    end
  end
end
