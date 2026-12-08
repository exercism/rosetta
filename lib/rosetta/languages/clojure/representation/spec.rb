module Rosetta::Languages::Clojure::Representation
  class Spec < Rosetta::Engine::Representation
    version 12

    # Rename symbols.
    names_are :sym # «count»

    # Rename the names that a form defines. Every form is a list, so
    # Normalise marks each of these names as a definition or a local.
    names_are_defined_by :definition,  # (defn «area» [width] ...)
                         :local        # (let [«total» (* price 2)] ...)

    # Drop these imports, because a solution that passes its tests has
    # already made every namespace it needs available.
    imports "(:require {{...}})",  # (ns app «(:require [clojure.string :as str])»)
            "[:require {{...}}]",  # (ns app «[:require [clojure.string :as str]]»)
            "(:use {{...}})",      # (ns app «(:use clojure.set)»)
            "[:use {{...}}]",      # (ns app «[:use clojure.set]»)
            "(:import {{...}})",   # (ns app «(:import java.util.Date)»)
            "[:import {{...}}]",   # (ns app «[:import java.util.Date]»)
            "(require {{...}})",   # «(require '[clojure.string :as str])»
            "(use {{...}})",       # «(use 'clojure.set)»
            "(import {{...}})"     # «(import java.util.Date)»

    # Drop imports only at the top level and inside these forms, because
    # `ns` holds the namespace's references, and a top-level `do` keeps its
    # body at the top level. Elsewhere, a list that looks like an import is
    # data or ordinary code, such as the keyword lookup `(:require m)`.
    imports_appear_in "(ns {{...}})", # «(ns app (:require [clojure.string :as str]))»
                      "(do {{...}})"  # «(do (require '[clojure.string :as str]))»
  end
end
