# The website shows the first lines of each solution on its card. This file
# says what to leave out of a CFML solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::CFML::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 4

    # Remove every comment, wherever it is.
    remove :comments # x = 1; «// The answer»

    # Skip the imports at the top of the file, up to the first other statement.
    skip_at_top "import" # «import com.example.Shape;»
  end
end
