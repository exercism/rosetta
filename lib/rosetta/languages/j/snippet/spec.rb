# The website shows the first lines of each solution on its card. This file
# says what to leave out of a J solution's snippet, so that the card shows the
# student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::J::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 1

    # Remove every comment, wherever it is.
    remove :comments # x =: 1 «NB. The answer»

    # Skip the scripts loaded at the top of the file, up to the first other sentence.
    skip_at_top "require", # «require 'strings'»
                "load"     # «load 'helpers.ijs'»
  end
end
