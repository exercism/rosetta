# The website shows the first lines of each solution on its card. This file
# says what to leave out of an ABAP solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::Abap::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 2

    # Work on lines, because the snippet skips the class's DEFINITION as a
    # block of lines.
    lines_only comments_from_tree: true

    # Remove every comment, wherever it is.
    remove :comments # DATA x TYPE i. «" The answer»

    # Skip the class's DEFINITION section at the top of the file, because it only lists what its IMPLEMENTATION defines.
    skip_at_top "CLASS" => "IMPLEMENTATION." # «CLASS zcl_leap DEFINITION.» ... «CLASS zcl_leap IMPLEMENTATION.»
  end
end
