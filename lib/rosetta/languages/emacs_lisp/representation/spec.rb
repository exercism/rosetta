module Rosetta::Languages::EmacsLisp::Representation
  class Spec < Rosetta::Engine::Representation
    version 9

    # Rename symbols, including quoted ones, so `'two-fer` in `provide` gets
    # the same placeholder as the function `two-fer`.
    names_are :symbol # «count», '«count»

    # Rename the names that GenerateAST marks as defined.
    names_are_defined_by :definition,  # (defun «area» (width) ...), (defvar «total» 0)
                         :variable     # (let ((«total» 0)) ...), (lambda («x») x)

    # Drop these imports, because a solution that passes its tests has
    # already loaded every feature it needs.
    imports "(require {{...}})" # «(require 'cl-lib)»

    # Drop imports only at the top level and inside these forms, because
    # they keep their body at the top level. Elsewhere, a list that looks
    # like an import is data or ordinary code, such as `'(require cl-lib)`.
    imports_appear_in "(progn {{...}})",             # «(progn (require 'cl-lib))»
                      "(eval-when-compile {{...}})", # «(eval-when-compile (require 'cl-lib))»
                      "(eval-and-compile {{...}})"   # «(eval-and-compile (require 'cl-lib))»
  end
end
