module Rosetta::Languages::Elm::Analysis
  # Gives the names bound by the code, in its declarations and its
  # patterns, so a check can tell them apart from the library's functions:
  #   diff a b = a        ->  "diff", "a" and "b"
  #   let max = 1 in max  ->  "max"
  #   ( x, { size } )     ->  "x" and "size"
  #   ( a, _ ) as pair    ->  "a" and "pair"
  class BoundNames
    include Mandate

    initialize_with :node

    def call
      names = []
      node&.each_descendant do |descendant|
        names << descendant.children.first.text if ["function_declaration_left", "lower_pattern"].include?(descendant.type)
      end
      names.uniq
    end
  end
end
