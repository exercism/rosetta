module Rosetta::Languages::Scheme::Representation
  class Spec < Rosetta::Engine::Representation
    version 10

    # Rename symbols.
    names_are :symbol # «count»

    # Rename the names that GenerateAST marks as defined.
    names_are_defined_by :definition # (define («area» «width») ...)

    # Drop these imports, because a solution that passes its tests has
    # already made every library it needs available.
    imports "(import {{...}})",        # «(import (rnrs))»
            "(use-modules {{...}})",   # «(use-modules (srfi srfi-1))»
            "(define-module {{...}})", # «(define-module (leap) #:export (leap-year?))»
            "(export {{...}})"         # (library (leap) «(export leap-year?)» ...)

    # Drop imports only at the top level and inside these forms, because
    # `library` and `define-library` hold the library's exports and imports,
    # and a top-level `begin` keeps its body at the top level. Elsewhere, a
    # list that looks like an import is data or ordinary code, such as
    # `'(import (rnrs))`.
    imports_appear_in "(library {{...}})",        # «(library (leap) (export leap-year?) (import (rnrs)) ...)»
                      "(define-library {{...}})", # «(define-library (leap) (export leap-year?) (import (scheme base)) ...)»
                      "(begin {{...}})"           # «(begin (import (rnrs)))»
  end
end
