require "test_helper"

class ClojureSnippetRulesTest < RosettaTest
  track "clojure"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (def one 1)

      ;; The next number

      (def two 2)
    SOLUTION
      (def one 1)

      (def two 2)
    SNIPPET
  end

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (def one 1)



      (def two 2)
    SOLUTION
      (def one 1)

      (def two 2)
    SNIPPET
  end

  def test_keeps_comment_forms
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defn add [left right]
        (+ left right))

      (comment
        (add 1 2))
    SOLUTION
      (defn add [left right]
        (+ left right))

      (comment
        (add 1 2))
    SNIPPET
  end

  def test_keeps_comment_markers_in_characters
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      (defn end-of-line? [letter]
        (= letter \;))
    SOLUTION
      (defn end-of-line? [letter]
        (= letter \;))
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defn greet [name]
        (str "Hello; " name))
    SOLUTION
      (defn greet [name]
        (str "Hello; " name))
    SNIPPET
  end

  def test_keeps_docstrings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defn add
        "Adds two numbers"
        [left right]
        (+ left right))
    SOLUTION
      (defn add
        "Adds two numbers"
        [left right]
        (+ left right))
    SNIPPET
  end

  def test_keeps_namespace_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (def limit 10)

      (ns maths)
    SOLUTION
      (def limit 10)

      (ns maths)
    SNIPPET
  end

  def test_keeps_requires_below_namespace
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (ns maths)

      (require '[clojure.string :as str])

      (defn shout [text]
        (str/upper-case text))
    SOLUTION
      (require '[clojure.string :as str])

      (defn shout [text]
        (str/upper-case text))
    SNIPPET
  end

  def test_removes_commented_out_forms_inside_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defn add [left right]
        (+ left #_10 right))
    SOLUTION
      (defn add [left right]
        (+ left  right))
    SNIPPET
  end

  def test_removes_commented_out_forms
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defn add [left right]
        (+ left right))

      #_(add 1 2)
    SOLUTION
      (defn add [left right]
        (+ left right))
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defn add [left right]
        (+ left right)) ; The sum
    SOLUTION
      (defn add [left right]
        (+ left right))
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;; Adds two numbers
      (defn add [left right]
        (+ left right))
    SOLUTION
      (defn add [left right]
        (+ left right))
    SNIPPET
  end

  def test_removes_namespace_after_comment
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;; Simple maths
      (ns maths)

      (defn add [left right]
        (+ left right))
    SOLUTION
      (defn add [left right]
        (+ left right))
    SNIPPET
  end

  def test_removes_namespace_with_requires
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (ns maths
        "Simple maths"
        (:require [clojure.string :as str]
                  [clojure.set :as set]))

      (defn add [left right]
        (+ left right))
    SOLUTION
      (defn add [left right]
        (+ left right))
    SNIPPET
  end

  def test_removes_namespace
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (ns maths)

      (defn add [left right]
        (+ left right))
    SOLUTION
      (defn add [left right]
        (+ left right))
    SNIPPET
  end

  def test_lasagna_with_docs_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (ns lasagna
        "Cooking lasagna"
        (:require [clojure.string :as str]))

      ;; How long the lasagna stays in the oven
      (def expected-time 40)



      (defn remaining-time
        "Minutes left in the oven"
        [elapsed]
        (- expected-time elapsed)) ; the rest

      #_(remaining-time 5)

      (defn preparation-time [layers]
        (* layers 2)) ; two minutes a layer
    SOLUTION
      (def expected-time 40)

      (defn remaining-time
        "Minutes left in the oven"
        [elapsed]
        (- expected-time elapsed))

      (defn preparation-time [layers]
        (* layers 2))
    SNIPPET
  end

  def test_two_fer_with_docs_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (ns two-fer)

      (comment
        (two-fer "Bob"))

      (defn two-fer
        "One for you, one for me"
        ([] (two-fer "you"))
        ([name]
         ;; The sentence
         (str "One for " name ", one for me.")))
    SOLUTION
      (comment
        (two-fer "Bob"))

      (defn two-fer
        "One for you, one for me"
        ([] (two-fer "you"))
        ([name]
         (str "One for " name ", one for me.")))
    SNIPPET
  end

  def test_shout_with_docs_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;; Shouting at people
      (ns shout)

      (require '[clojure.string :as str])

      (defn shout [text]
        (str/upper-case text)) ; loud

      ;; Quiet again

      (defn whisper [text]
        (str/lower-case text))
    SOLUTION
      (require '[clojure.string :as str])

      (defn shout [text]
        (str/upper-case text))

      (defn whisper [text]
        (str/lower-case text))
    SNIPPET
  end
end
