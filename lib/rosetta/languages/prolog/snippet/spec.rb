# The website shows the first lines of each solution on its card. This file
# says what to leave out of a Prolog solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::Prolog::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 3

    # Remove every comment, wherever it is.
    remove :comments # X = 1, «% The answer»

    # Skip the module declaration and the imports at the top of the file, up
    # to the first other statement.
    skip_at_top ":- module",       # «:- module(leap, [leap/1]).»
                ":- use_module",   # «:- use_module(library(lists)).»
                ":- ensure_loaded" # «:- ensure_loaded(library(lists)).»
  end
end
