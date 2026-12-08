module Rosetta::Languages::CommonLisp::Representation
  class Spec < Rosetta::Engine::Representation
    version 10

    # Rename symbols and keywords. A keyword and a symbol with the same text
    # get the same placeholder, so `:twofer` and `twofer` stay one name.
    names_are :sym_lit,    # «count»
              :kwd_symbol  # :«count»

    # Rename the names that GenerateAST marks as defined.
    names_are_defined_by :definition,  # (defun «area» (width) ...)
                         :variable     # (let ((«total» 0)) ...)

    # Drop these imports and exports, because a solution that passes its
    # tests has already made every name it needs available.
    imports "(require {{...}})",        # «(require :asdf)»
            "(use-package {{...}})",    # «(use-package :cl-ppcre)»
            "(import {{...}})",         # «(import 'cl-ppcre:split)»
            "(export {{...}})",         # «(export 'twofer)»
            "(:use {{...}})",           # (defpackage :two-fer «(:use :cl)»)
            "(:import-from {{...}})",   # (defpackage :two-fer «(:import-from :uiop :split-string)»)
            "(:export {{...}})"         # (defpackage :two-fer «(:export :twofer)»)

    # Drop imports only at the top level and inside these forms, because a
    # top-level `progn`, `eval-when`, `locally`, `macrolet` or
    # `symbol-macrolet` keeps its body at the top level, and `defpackage`
    # holds the package's options. GenerateAST puts the options in a node of
    # their own, so `defpackage`'s pattern has a second `{{...}}` for them.
    # Elsewhere, a list that looks like an import is data or ordinary code,
    # such as `'(export twofer)`.
    imports_appear_in "(defpackage {{...}} {{...}})", # «(defpackage :two-fer (:use :cl))»
                      :package_options,               # (defpackage :two-fer «(:use :cl) (:export :twofer)»)
                      "(progn {{...}})",              # «(progn (require :asdf))»
                      "(eval-when {{...}})",          # «(eval-when (:compile-toplevel) (require :asdf))»
                      "(locally {{...}})",            # «(locally (require :asdf))»
                      "(macrolet {{...}})",           # «(macrolet ((m () 1)) (require :asdf))»
                      "(symbol-macrolet {{...}})"     # «(symbol-macrolet ((x 1)) (require :asdf))»

    # Let code patterns use `cl` as a name, because it is the nickname of the
    # package `common-lisp`, although the grammar reads it as a keyword.
    keywords_used_as_names "cl" # (:use «:cl»)
  end
end
