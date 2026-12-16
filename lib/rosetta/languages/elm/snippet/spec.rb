# The website shows the first lines of each solution on its card. This file
# says what to leave out of an Elm solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::Elm::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 2

    # Remove every comment, wherever it is.
    remove :comments # x = 1 «-- The answer»

    # Skip the module declaration and imports at the top of the file, up to the first other statement.
    skip_at_top "module", # «module Leap exposing (isLeapYear)»
                "import"  # «import List»
  end
end
