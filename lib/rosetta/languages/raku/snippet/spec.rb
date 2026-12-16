# The website shows the first lines of each solution on its card. This file
# says what to leave out of a Raku solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::Raku::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 3

    # Remove every comment, wherever it is. common/spec.rb counts pod blocks as comments.
    remove :comments # my $x = 1; «# The answer»

    # Skip the unit declarations and imports at the top of the file, up to the first other statement.
    skip_at_top "unit", # «unit module Leap;»
                "use"   # «use v6;»
  end
end
