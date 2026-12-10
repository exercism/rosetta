module Rosetta::Languages::J::Representation
  class Spec < Rosetta::Engine::Representation
    version 2

    # Rename names. A primitive ends with `.` or `:`, and a definition's
    # arguments have a type of their own, so neither is ever one.
    names_are :identifier # «total» =: 0

    # Rename the names that assignments, `for_name.` loops and labels define.
    names_are_defined_by :names,                   # '«lo» «hi»' =. y
                         assignment: :left,        # «total» =: 0
                         for_statement: :name,     # for_«item». y do. end.
                         label_statement: :label   # label_«again».

    # Drop each import, because a solution that passes its tests has already
    # loaded everything it needs.
    imports "require {{_}}", # «require 'strings'»
            "load {{_}}"     # «load 'helpers.ijs'»
  end
end
