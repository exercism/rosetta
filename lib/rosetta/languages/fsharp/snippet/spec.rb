# The website shows the first lines of each solution on its card. This file
# says what to leave out of an F# solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::FSharp::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 3

    # Remove every comment, wherever it is.
    remove :comments # let x = 1 «// The answer»

    # Skip the module declaration and opens at the top of the file, up to the first other statement.
    skip_at_top "module",    # «module Leap»
                "namespace", # «namespace Exercism»
                "open"       # «open System»

    # Skip only the header line of a module or namespace, and show the code inside it.
    containers :named_module, # «module Leap» ...
               :module_defn,  # «module Helpers =» ...
               :namespace     # «namespace Exercism» ...

    # Remove the indentation of the code inside a module or namespace.
    unindent
  end
end
