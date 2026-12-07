# The website shows the first lines of each solution on its card. This file
# says what to leave out of a Batch solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::Batch::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 1

    # Remove every comment, wherever it is.
    remove :comments # set x=1 & «rem The answer»
  end
end
