require "test_helper"

class ClojureRepresentationRulesTest < RosettaTest
  track "clojure"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      (defn add [left right]
        (+ left right)
    SOLUTION
  end

  def test_counts_the_parameters_skipped_by_shorthand_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      (reduce #(inc %2) numbers)
    SOLUTION
      (reduce (fn [total number] (inc number)) numbers)
    SAME
  end

  def test_drops_comment_forms
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn add [left right]
        (+ left right))

      (comment
        (add 1 2))
    SOLUTION
      (defn add [left right]
        (+ left right))
    SAME
  end

  def test_drops_commented_out_forms
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn add [left right]
        #_(println left)
        (+ left right))

      #_(add 1 2)
    SOLUTION
      (defn add [left right]
        (+ left right))
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      ;; Adds two numbers
      (defn add [left right]
        (+ left right)) ; The sum
    SOLUTION
      (defn add [left right]
        (+ left right))
    SAME
  end

  def test_drops_docstrings_and_attribute_maps_of_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn add
        "Adds two numbers"
        {:added "1.0"}
        [left right]
        (+ left right))
    SOLUTION
      (defn add
        [left right]
        (+ left right))
    SAME
  end

  def test_drops_docstrings_and_attribute_maps_of_namespaces
    assert_same_representation <<~SOLUTION, <<~SAME
      (ns maths
        "Simple maths"
        {:author "Ada"})
    SOLUTION
      (ns maths)
    SAME
  end

  def test_drops_metadata_and_type_hints
    assert_same_representation <<~SOLUTION, <<~SAME
      (def ^{:private true} limit 5)
      (defn ^:private shout [^String name]
        (.toUpperCase name))
    SOLUTION
      (def limit 5)
      (defn shout [name]
        (.toUpperCase name))
    SAME
  end

  def test_drops_nil_at_the_top_level
    assert_same_representation <<~SOLUTION, <<~SAME
      (def limit 5)
      nil
    SOLUTION
      (def limit 5)
    SAME
  end

  def test_drops_requires_below_the_namespace
    assert_same_representation <<~SOLUTION, <<~SAME
      (ns shop)
      (require '[clojure.string :as str])
      (use 'clojure.set)
      (import java.util.Date)
      (def limit 5)
    SOLUTION
      (ns shop)
      (def limit 5)
    SAME
  end

  def test_drops_requires_in_a_do_at_the_top_level
    assert_same_representation <<~SOLUTION, <<~SAME
      (do
        (require '[clojure.string :as str])
        (def limit 5))
    SOLUTION
      (do
        (def limit 5))
    SAME
  end

  def test_drops_requires_in_square_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      (ns shop
        [:require [clojure.string :as str]]
        [:use clojure.set]
        [:import java.util.Date])
    SOLUTION
      (ns shop)
    SAME
  end

  def test_drops_requires_uses_and_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      (ns shop
        (:require [clojure.string :as str])
        (:use [clojure.set :only [union]])
        (:import (java.util Date Map)))
    SOLUTION
      (ns shop)
    SAME
  end

  def test_ignores_brackets_around_threaded_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      (defn change [number]
        (-> number (inc) (str)))
    SOLUTION
      (defn change [number]
        (-> number inc str))
    SAME
  end

  def test_ignores_commas_and_line_breaks
    assert_same_representation <<~SOLUTION, <<~SAME
      (def sizes
        [1, 2, 3]
        )
    SOLUTION
      (def sizes [1 2 3])
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      (def rate 1e3)
    SOLUTION
      (def rate 1000.0)
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (def limit 0x1F)
    SOLUTION
      (def limit 31)
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (def limit 017)
    SOLUTION
      (def limit 15)
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      (def rate 1.50)
    SOLUTION
      (def rate 1.5)
    SAME
  end

  def test_keeps_brackets_that_call_a_function
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn greet []
        (str "Hello"))
    SOLUTION
      (defn greet []
        str "Hello")
    DIFFERENT
  end

  def test_keeps_calls_at_the_top_level
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn add [left right]
        (+ left right))

      (add 1 2)
    SOLUTION
      (defn add [left right]
        (+ left right))
    DIFFERENT
  end

  def test_keeps_calls_of_macros_that_call_themselves
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defmacro repeat-code [code]
        `(repeat-code ~code))
      (defn start []
        (repeat-code (println "Hello")))
    SOLUTION
      (source
        (list_lit defmacro
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2))
              (syn_quoting_lit `
                (list_lit PLACEHOLDER_1
                  (unquoting_lit ~ PLACEHOLDER_2))))))
        (list_lit def
          (definition PLACEHOLDER_3)
          (list_lit fn*
            (list_lit
              (vec_lit)
              (list_lit PLACEHOLDER_1
                (list_lit println "Hello"))))))

      PLACEHOLDER_1: repeat-code
      PLACEHOLDER_2: code
      PLACEHOLDER_3: start
    REPRESENTATION
  end

  def test_keeps_calls_of_macros_that_run_code
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defmacro add-size [text]
        `(+ 1 ~(count text)))
      (defn change []
        (add-size "three"))
    SOLUTION
      (source
        (list_lit defmacro
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2))
              (syn_quoting_lit `
                (list_lit + 1
                  (unquoting_lit ~
                    (list_lit count PLACEHOLDER_2)))))))
        (list_lit def
          (definition PLACEHOLDER_3)
          (list_lit fn*
            (list_lit
              (vec_lit)
              (list_lit PLACEHOLDER_1 "three")))))

      PLACEHOLDER_1: add-size
      PLACEHOLDER_2: text
      PLACEHOLDER_3: change
    REPRESENTATION
  end

  def test_keeps_calls_of_macros_that_take_apart_parameters
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defmacro add-pair [[left right]]
        `(+ ~left ~right))
      (defn change []
        (add-pair [1 2]))
    SOLUTION
      (source
        (list_lit defmacro
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit G__1)
              (list_lit let
                (vec_lit G__2 G__1
                  (local PLACEHOLDER_2)
                  (list_lit nth G__2 0 nil)
                  (local PLACEHOLDER_3)
                  (list_lit nth G__2 1 nil))
                (syn_quoting_lit `
                  (list_lit +
                    (unquoting_lit ~ PLACEHOLDER_2)
                    (unquoting_lit ~ PLACEHOLDER_3)))))))
        (list_lit def
          (definition PLACEHOLDER_4)
          (list_lit fn*
            (list_lit
              (vec_lit)
              (list_lit PLACEHOLDER_1
                (vec_lit 1 2))))))

      PLACEHOLDER_1: add-pair
      PLACEHOLDER_2: left
      PLACEHOLDER_3: right
      PLACEHOLDER_4: change
    REPRESENTATION
  end

  def test_keeps_calls_of_macros_without_a_template
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defmacro add-one [number]
        (list 'inc number))
      (defn change [left]
        (add-one left))
    SOLUTION
      (source
        (list_lit defmacro
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2))
              (list_lit list
                (list_lit quote inc) PLACEHOLDER_2))))
        (list_lit def
          (definition PLACEHOLDER_3)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_4))
              (list_lit PLACEHOLDER_1 PLACEHOLDER_4)))))

      PLACEHOLDER_1: add-one
      PLACEHOLDER_2: number
      PLACEHOLDER_3: change
      PLACEHOLDER_4: left
    REPRESENTATION
  end

  def test_keeps_code_in_extra_files
    solution = { "src/car.clj" => <<~CAR, "src/helpers.clj" => <<~HELPERS }
      (def wheels 4)
    CAR
      (def doors 5)
    HELPERS
    different = { "src/car.clj" => <<~CAR }
      (def wheels 4)
    CAR
    refute_same_representation solution, different
  end

  def test_keeps_conditions_apart_from_asserts
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn half [number]
        {:pre [(even? number)]}
        (/ number 2))
    SOLUTION
      (defn half [number]
        (assert (even? number))
        (/ number 2))
    DIFFERENT
  end

  def test_keeps_empty_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (def items ())
    SOLUTION
      (def items [])
    DIFFERENT
  end

  def test_keeps_escapes_apart_from_line_breaks
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      (def text "one\ntwo")
    SOLUTION
      (def text "one
      two")
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (def limit 1.0)
    SOLUTION
      (def limit 1)
    DIFFERENT
  end

  def test_keeps_for_with_let_and_while_as_written
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (for [row rows
            column columns
            :let [size (* row column)]
            :while (odd? size)]
        size)
    SOLUTION
      (source
        (list_lit for
          (vec_lit
            (local PLACEHOLDER_1) rows
            (local PLACEHOLDER_2) columns :let
            (vec_lit
              (local PLACEHOLDER_3)
              (list_lit * PLACEHOLDER_1 PLACEHOLDER_2)) :while
            (list_lit odd? PLACEHOLDER_3)) PLACEHOLDER_3))

      PLACEHOLDER_1: row
      PLACEHOLDER_2: column
      PLACEHOLDER_3: size
    REPRESENTATION
  end

  def test_keeps_keys_that_hold_keywords_as_written
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (let [{:keys [:width]} box]
        width)
    SOLUTION
      (source
        (list_lit let
          (vec_lit
            (map_lit :keys
              (vec_lit :width)) box) width))
    REPRESENTATION
  end

  def test_keeps_keyword_lookups_that_look_like_requires
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn settings [options]
        (:require options))
    SOLUTION
      (defn settings [options]
        (:use options))
    DIFFERENT
  end

  def test_keeps_lists_that_contain_comment
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defn words [extra]
        (list 1 comment extra))
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2))
              (list_lit list 1 comment PLACEHOLDER_2)))))

      PLACEHOLDER_1: words
      PLACEHOLDER_2: extra
    REPRESENTATION
  end

  def test_keeps_lists_that_contain_import_words
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defn words [extra]
        [(list 1 require extra)
         (list 1 import extra)
         (list 1 :require extra)
         [1 :require extra]])
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_2))
              (vec_lit
                (list_lit list 1 require PLACEHOLDER_2)
                (list_lit list 1 import PLACEHOLDER_2)
                (list_lit list 1 :require PLACEHOLDER_2)
                (vec_lit 1 :require PLACEHOLDER_2))))))

      PLACEHOLDER_1: words
      PLACEHOLDER_2: extra
    REPRESENTATION
  end

  def test_keeps_maps_after_a_rest_marker_as_written
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (let [[name & {:keys [color]}] options]
        (println name color))
      (defn describe [[name & {:keys [color]}]]
        (str name color))
    SOLUTION
      (source
        (list_lit let
          (vec_lit
            (vec_lit
              (local PLACEHOLDER_1) &
              (map_lit :keys
                (vec_lit
                  (local PLACEHOLDER_2)))) options)
          (list_lit println PLACEHOLDER_1 PLACEHOLDER_2))
        (list_lit def
          (definition PLACEHOLDER_3)
          (list_lit fn*
            (list_lit
              (vec_lit
                (vec_lit
                  (local PLACEHOLDER_1) &
                  (map_lit :keys
                    (vec_lit
                      (local PLACEHOLDER_2)))))
              (list_lit str PLACEHOLDER_1 PLACEHOLDER_2)))))

      PLACEHOLDER_1: name
      PLACEHOLDER_2: color
      PLACEHOLDER_3: describe
    REPRESENTATION
  end

  def test_keeps_other_macros_as_written
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (doseq [number numbers]
        (println number))
    SOLUTION
      (source
        (list_lit doseq
          (vec_lit
            (local PLACEHOLDER_1) numbers)
          (list_lit println PLACEHOLDER_1)))

      PLACEHOLDER_1: number
    REPRESENTATION
  end

  def test_keeps_other_namespace_clauses
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (ns shop
        (:refer-clojure :exclude [map]))
    SOLUTION
      (ns shop)
    DIFFERENT
  end

  def test_keeps_patterns_in_loop_as_written
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (loop [[start & others] numbers]
        (recur others))
    SOLUTION
      (source
        (list_lit loop
          (vec_lit
            (vec_lit
              (local PLACEHOLDER_1) &
              (local PLACEHOLDER_2)) numbers)
          (list_lit recur PLACEHOLDER_2)))

      PLACEHOLDER_1: start
      PLACEHOLDER_2: others
    REPRESENTATION
  end

  def test_keeps_ratios_suffixes_and_other_bases_as_written
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (def numbers [2/4 2r101 1N 0.5M])
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (vec_lit 2/4 2r101 1N 0.5M)))

      PLACEHOLDER_1: numbers
    REPRESENTATION
  end

  def test_keeps_requires_inside_other_code
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      (defn load-helpers []
        (require 'clojure.set))
      (def first-line '(require clojure.set))
      (defmacro load-library [library]
        `(use ~library))
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (list_lit fn*
            (list_lit
              (vec_lit)
              (list_lit require
                (list_lit quote clojure.set)))))
        (list_lit def
          (definition PLACEHOLDER_2)
          (list_lit quote
            (list_lit require clojure.set)))
        (list_lit defmacro
          (definition PLACEHOLDER_3)
          (list_lit fn*
            (list_lit
              (vec_lit
                (local PLACEHOLDER_4))
              (syn_quoting_lit `
                (list_lit use
                  (unquoting_lit ~ PLACEHOLDER_4)))))))

      PLACEHOLDER_1: load-helpers
      PLACEHOLDER_2: first-line
      PLACEHOLDER_3: load-library
      PLACEHOLDER_4: library
    REPRESENTATION
  end

  def test_keeps_strings_after_the_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn add [left right]
        "Adds two numbers"
        (+ left right))
    SOLUTION
      (defn add [left right]
        (+ left right))
    DIFFERENT
  end

  def test_keeps_strings_at_the_top_level
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      "Adds two numbers"
      (defn add [left right]
        (+ left right))
    SOLUTION
      (defn add [left right]
        (+ left right))
    DIFFERENT
  end

  def test_keeps_strings_keywords_characters_and_patterns_apart
    assert_representation <<~'SOLUTION', <<~'REPRESENTATION'
      (def values ["a" :a ::a \a #"a"])
    SOLUTION
      (source
        (list_lit def
          (definition PLACEHOLDER_1)
          (vec_lit "a" :a ::a "\\a" "#\"a\"")))

      PLACEHOLDER_1: values
    REPRESENTATION
  end

  def test_keeps_templates_as_written
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defmacro greet-if [test]
        `(when ~test "Hello"))
    SOLUTION
      (defmacro greet-if [test]
        `(if ~test (do "Hello")))
    DIFFERENT
  end

  def test_keeps_the_defaults_of_keys
    assert_same_representation <<~SOLUTION, <<~SAME
      (let [{:keys [width height] :or {height 1}} box]
        (* width height))
    SOLUTION
      (let [{width :width height :height :or {height 1}} box]
        (* width height))
    SAME
  end

  def test_keeps_the_namespace_of_a_call
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn shout [name]
        (str/upper-case name))
    SOLUTION
      (defn shout [name]
        (string/upper-case name))
    DIFFERENT
  end

  def test_keeps_variables_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defn area [width height]
        (let [size (* width height)]
          (* size size)))
    SOLUTION
      (defn area [width height]
        (let [size (* width height)]
          (* size width)))
    DIFFERENT
  end
end
