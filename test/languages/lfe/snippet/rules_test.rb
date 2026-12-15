require "test_helper"

class LfeSnippetRulesTest < RosettaTest
  track "lfe"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defun add (left right) (+ left right))



      (defun sub (left right) (- left right))
    SOLUTION
      (defun add (left right) (+ left right))

      (defun sub (left right) (- left right))
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defun rate () "100; sure")
    SOLUTION
      (defun rate () "100; sure")
    SNIPPET
  end

  def test_keeps_include_file_at_top
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (include-file "maths.lfe")

      (defun add (left right) (+ left right))
    SOLUTION
      (include-file "maths.lfe")

      (defun add (left right) (+ left right))
    SNIPPET
  end

  def test_keeps_include_lib_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defun add (left right) (+ left right))

      (include-lib "lfe/include/clj.lfe")
    SOLUTION
      (defun add (left right) (+ left right))

      (include-lib "lfe/include/clj.lfe")
    SNIPPET
  end

  def test_keeps_module_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defun add (left right) (+ left right))

      (defmodule maths
        (export (add 2)))
    SOLUTION
      (defun add (left right) (+ left right))

      (defmodule maths
        (export (add 2)))
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defun add (left right) (+ left right)) ; the sum
    SOLUTION
      (defun add (left right) (+ left right))
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ; Adds two numbers
      (defun add (left right) (+ left right))
    SOLUTION
      (defun add (left right) (+ left right))
    SNIPPET
  end

  def test_skips_include_libs
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (include-lib "lfe/include/clj.lfe")

      (defun add (left right) (+ left right))
    SOLUTION
      (defun add (left right) (+ left right))
    SNIPPET
  end

  def test_skips_module_and_include_lib
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defmodule maths
        (export (add 2)))

      (include-lib "lfe/include/clj.lfe")

      (defun add (left right) (+ left right))
    SOLUTION
      (defun add (left right) (+ left right))
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defmodule maths
        (export (add 2)))

      (defun add (left right) (+ left right))
    SOLUTION
      (defun add (left right) (+ left right))
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      (defun add (left right) (+ left right))


    SOLUTION
      (defun add (left right) (+ left right))
    SNIPPET
  end

  def test_lasagna_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;; Lasagna
      (defmodule lasagna
        (export (remaining-time 1)))

      (include-lib "lfe/include/clj.lfe")

      ;; How long the lasagna stays in the oven
      (defun expected-time () 40)



      (defun remaining-time (elapsed)
        (- (expected-time) elapsed)) ; the rest

      (defun preparation-time (layers)
        (* layers 2)) ; two minutes a layer
    SOLUTION
      (defun expected-time () 40)

      (defun remaining-time (elapsed)
        (- (expected-time) elapsed))

      (defun preparation-time (layers)
        (* layers 2))
    SNIPPET
  end

  def test_two_fer_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defmodule two-fer
        (export (two-fer 1)))

      ;; The sentence
      (defun two-fer (name)
        (++ "One for " name ", one for me.")) ; done



      (defun shout (text)
        (string:to_upper text))
    SOLUTION
      (defun two-fer (name)
        (++ "One for " name ", one for me."))

      (defun shout (text)
        (string:to_upper text))
    SNIPPET
  end

  def test_leap_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;;; Leap years
      (defmodule leap
        (export (leap-year? 1)))
      (include-lib "lfe/include/clj.lfe")

      (defun divisible? (number divisor) ; helper
        (== 0 (rem number divisor)))

      ;; The rule
      (defun leap-year? (year)
        (andalso (divisible? year 4)
                 (orelse (not (divisible? year 100))
                         (divisible? year 400))))
    SOLUTION
      (defun divisible? (number divisor)
        (== 0 (rem number divisor)))

      (defun leap-year? (year)
        (andalso (divisible? year 4)
                 (orelse (not (divisible? year 100))
                         (divisible? year 400))))
    SNIPPET
  end
end
