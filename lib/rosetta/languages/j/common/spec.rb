module Rosetta::Languages::J::Common
  class Spec < Rosetta::Engine::Language
    tracks "j"
    grammar "j"
    extensions ".ijs"

    # Treat these as comments. `Note` does nothing in a script, and jconsole
    # skips a first line that starts with `#!`.
    comments_are :comment, # x =: 1 «NB. The answer»
                 :note,    # «Note 'Leap' ... )»
                 :shebang  # «#!/usr/bin/ijconsole»
  end
end
