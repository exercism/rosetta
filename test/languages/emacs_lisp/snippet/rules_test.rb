require "test_helper"

class EmacsLispSnippetRulesTest < RosettaTest
  track "emacs-lisp"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defvar one 1)



      (defvar two 2)
    SOLUTION
      (defvar one 1)

      (defvar two 2)
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defvar url "https://exercism.org ; home")
    SOLUTION
      (defvar url "https://exercism.org ; home")
    SNIPPET
  end

  def test_keeps_requires_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defvar limit 10)
      (require 'cl-lib)
      (defun show ()
        limit)
    SOLUTION
      (defvar limit 10)
      (require 'cl-lib)
      (defun show ()
        limit)
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defun add (left right)
        (+ left right)) ; the sum
    SOLUTION
      (defun add (left right)
        (+ left right))
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;; Adds two numbers
      (defun add (left right)
        (+ left right))
    SOLUTION
      (defun add (left right)
        (+ left right))
    SNIPPET
  end

  def test_skips_requires
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (require 'cl-lib)
      (require 'subr-x)
      (defun add (left right)
        (+ left right))
    SOLUTION
      (defun add (left right)
        (+ left right))
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET

      (defvar one 1)

    SOLUTION
      (defvar one 1)
    SNIPPET
  end

  def test_lasagna_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;;; lasagna.el --- Lasagna  -*- lexical-binding: t; -*-

      (require 'cl-lib)

      ;; How long the lasagna stays in the oven
      (defvar lasagna-expected-time 40)



      (defun lasagna-remaining-time (elapsed)
        "Minutes left in the oven"
        (- lasagna-expected-time elapsed)) ; the rest

      (defun lasagna-preparation-time (layers)
        (* layers 2)) ; two minutes a layer

      (provide 'lasagna)
    SOLUTION
      (defvar lasagna-expected-time 40)

      (defun lasagna-remaining-time (elapsed)
        "Minutes left in the oven"
        (- lasagna-expected-time elapsed))

      (defun lasagna-preparation-time (layers)
        (* layers 2))

      (provide 'lasagna)
    SNIPPET
  end

  def test_two_fer_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (require 'subr-x)

      ;; The sentence
      (defun two-fer (&optional name)
        "One for you, one for me"
        (format "One for %s, one for me." (or name "you"))) ; done



      (defun shout (text)
        (upcase text))
    SOLUTION
      (defun two-fer (&optional name)
        "One for you, one for me"
        (format "One for %s, one for me." (or name "you")))

      (defun shout (text)
        (upcase text))
    SNIPPET
  end

  def test_leap_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;;; leap.el --- Leap years

      (require 'cl-lib)

      (defun divisible-p (number divisor) ; helper
        (zerop (mod number divisor)))

      ;; The rule
      (defun leap-year-p (year)
        (and (divisible-p year 4)
             (or (not (divisible-p year 100))
                 (divisible-p year 400))))

      (provide 'leap)
    SOLUTION
      (defun divisible-p (number divisor)
        (zerop (mod number divisor)))

      (defun leap-year-p (year)
        (and (divisible-p year 4)
             (or (not (divisible-p year 100))
                 (divisible-p year 400))))

      (provide 'leap)
    SNIPPET
  end
end
