# The website shows the first lines of each solution on its card. This file
# says what to leave out of an ARM64 assembly solution's snippet, so that the
# card shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::Arm64Assembly::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 3

    # Remove every comment, wherever it is.
    remove :comments # mov x0, #1 «// The answer»
  end
end
