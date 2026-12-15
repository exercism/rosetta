require "test_helper"

class CommonLispSnippetRulesTest < RosettaTest
  track "common-lisp"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defvar *one* 1)



      (defvar *two* 2)
    SOLUTION
      (defvar *one* 1)

      (defvar *two* 2)
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defvar *url* "https://exercism.org ; home")
    SOLUTION
      (defvar *url* "https://exercism.org ; home")
    SNIPPET
  end

  def test_keeps_in_package_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defvar *limit* 10)
      (in-package :maths)
      (defun show ()
        *limit*)
    SOLUTION
      (defvar *limit* 10)
      (in-package :maths)
      (defun show ()
        *limit*)
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #| Adds two numbers |#
      (defun add (left right)
        (+ left right))
    SOLUTION
      (defun add (left right)
        (+ left right))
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

  def test_skips_defpackage
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (defpackage :maths
        (:use :cl))
      (defun add (left right)
        (+ left right))
    SOLUTION
      (defun add (left right)
        (+ left right))
    SNIPPET
  end

  def test_skips_in_package
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (in-package :maths)
      (defun add (left right)
        (+ left right))
    SOLUTION
      (defun add (left right)
        (+ left right))
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET

      (defvar *one* 1)

    SOLUTION
      (defvar *one* 1)
    SNIPPET
  end

  def test_lasagna_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET


      (defpackage :lasagna
        (:use :cl)
        (:export :remaining-time))

      (in-package :lasagna)

      ;; How long the lasagna stays in the oven
      (defvar *expected-time* 40)



      #| Minutes left in the oven |#
      (defun remaining-time (elapsed)
        (- *expected-time* elapsed)) ; the rest

      (defun preparation-time (layers)
        (* layers 2)) ; two minutes a layer

    SOLUTION
      (defvar *expected-time* 40)

      (defun remaining-time (elapsed)
        (- *expected-time* elapsed))

      (defun preparation-time (layers)
        (* layers 2))
    SNIPPET
  end

  def test_two_fer_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (in-package :two-fer)

      ;; The sentence
      (defun twofer (&optional name)
        "One for you, one for me"
        (format nil "One for ~A, one for me." (or name "you"))) ; done



      (defun shout (text)
        #| Loud |#
        (string-upcase text))
    SOLUTION
      (defun twofer (&optional name)
        "One for you, one for me"
        (format nil "One for ~A, one for me." (or name "you")))

      (defun shout (text)
        (string-upcase text))
    SNIPPET
  end

  def test_leap_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;;; Leap years
      (defpackage :leap
        (:use :cl)
        (:export :leap-year-p))
      (in-package :leap)

      (defun divisible-p (number divisor) ; helper
        (zerop (mod number divisor)))

      ;; The rule
      (defun leap-year-p (year)
        (and (divisible-p year 4)
             (or (not (divisible-p year 100))
                 (divisible-p year 400))))
    SOLUTION
      (defun divisible-p (number divisor)
        (zerop (mod number divisor)))

      (defun leap-year-p (year)
        (and (divisible-p year 4)
             (or (not (divisible-p year 100))
                 (divisible-p year 400))))
    SNIPPET
  end
end
