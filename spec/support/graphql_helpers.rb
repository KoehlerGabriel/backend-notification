# frozen_string_literal: true

module GraphqlHelpers
  def execute_graphql(query, variables: {}, context: {})
    BackendSchema.execute(
      query,
      variables: variables,
      context: context
    ).to_h
  end
end
