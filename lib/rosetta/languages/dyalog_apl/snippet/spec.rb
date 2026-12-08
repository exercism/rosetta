# The website shows the first lines of each solution on its card. This file
# says what to leave out of a Dyalog APL solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::DyalogApl::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 1

    # Remove every comment, wherever it is.
    remove :comments # x←1 «⍝ The answer»

    # Skip the header line of a namespace at the top of the file.
    skip_at_top ":Namespace" # «:Namespace Leap»

    # Skip only the header line and the closing line of a namespace, and show the code inside it.
    containers :namespace_script           # «:Namespace Leap» ...
    container_ends :endnamespace_statement # «:EndNamespace»

    # Remove the indentation of the code inside a namespace.
    unindent
  end
end
