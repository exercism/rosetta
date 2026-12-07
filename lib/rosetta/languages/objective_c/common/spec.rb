module Rosetta::Languages::ObjectiveC::Common
  class Spec < Rosetta::Engine::Language
    tracks "objective-c"
    grammar "objc"
    extensions ".m", ".h"

    # Treat these as comments.
    comments_are :comment # int x = 1; «// The answer»

    # Keep the name of a selector, because the grammar leaves it out of the
    # tree.
    text_between_children :selector_expression # @selector(«isLeapYear:»)
  end
end
