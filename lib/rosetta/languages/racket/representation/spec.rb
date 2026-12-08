module Rosetta::Languages::Racket::Representation
  class Spec < Rosetta::Engine::Representation
    version 8

    # Rename symbols.
    names_are :symbol # «total»

    # Rename the names that GenerateAST marks as defined.
    names_are_defined_by :definition # (define («area» width) ...)

    # Drop these imports, because a solution that passes its tests has
    # already loaded every module it needs.
    imports "(require {{...}})",       # «(require racket/list)»
            "(require/typed {{...}})"  # «(require/typed racket/list [first (-> (Listof Integer) Integer)])»

    # Drop imports only at the top level and inside these forms, because
    # Racket only allows `require` at a module's level, and a `begin` there
    # keeps its body at that level. Elsewhere, a list that looks like an
    # import is data, such as `'(require racket/list)`.
    imports_appear_in "(module {{...}})",           # «(module leap racket (require racket/list) ...)»
                      "(module* {{...}})",          # «(module* main #f (require racket/list) ...)»
                      "(module+ {{...}})",          # «(module+ test (require rackunit) ...)»
                      "(begin {{...}})",            # «(begin (require racket/list))»
                      "(begin-for-syntax {{...}})"  # «(begin-for-syntax (require racket/list))»
  end
end
