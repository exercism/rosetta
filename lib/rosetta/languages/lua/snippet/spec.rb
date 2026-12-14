# The website shows the first lines of each solution on its card. This file
# says what to leave out of a Lua solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::Lua::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 3

    # Remove every comment, wherever it is.
    remove :comments # local x = 1 «-- The answer»

    # Skip the `#!` line at the top of the file, because the grammar doesn't
    # read it as a comment.
    skip_at_top "#!" # «#!/usr/bin/env lua»
  end
end
