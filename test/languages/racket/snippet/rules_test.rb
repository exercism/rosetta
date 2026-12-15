require "test_helper"

class RacketSnippetRulesTest < RosettaTest
  track "racket"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (define one 1)



      (define two 2)
    SOLUTION
      (define one 1)

      (define two 2)
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (define url "https://exercism.org ; home")
    SOLUTION
      (define url "https://exercism.org ; home")
    SNIPPET
  end

  def test_keeps_requires_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (define limit 10)
      (require racket/list)
      (define (show)
        limit)
    SOLUTION
      (define limit 10)
      (require racket/list)
      (define (show)
        limit)
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #| Adds two numbers |#
      (define (add left right)
        (+ left right))
    SOLUTION
      (define (add left right)
        (+ left right))
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (define (add left right)
        (+ left right)) ; the sum
    SOLUTION
      (define (add left right)
        (+ left right))
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ;; Adds two numbers
      (define (add left right)
        (+ left right))
    SOLUTION
      (define (add left right)
        (+ left right))
    SNIPPET
  end

  def test_removes_datum_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (define (add left right)
        #;(displayln left)
        (+ left right))
    SOLUTION
      (define (add left right)
        (+ left right))
    SNIPPET
  end

  def test_skips_provide
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (provide add)
      (define (add left right)
        (+ left right))
    SOLUTION
      (define (add left right)
        (+ left right))
    SNIPPET
  end

  def test_skips_requires
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (require racket/list)
      (define (add left right)
        (+ left right))
    SOLUTION
      (define (add left right)
        (+ left right))
    SNIPPET
  end

  def test_skips_the_language_line
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #lang racket
      (define (add left right)
        (+ left right))
    SOLUTION
      (define (add left right)
        (+ left right))
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET

      (define one 1)

    SOLUTION
      (define one 1)
    SNIPPET
  end

  def test_lasagna_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #lang racket

      (provide remaining-time)

      (require racket/list)

      ;; How long the lasagna stays in the oven
      (define expected-time 40)



      #| Minutes left in the oven |#
      (define (remaining-time elapsed)
        (- expected-time elapsed)) ; the rest

      (define (preparation-time layers)
        (* layers 2)) #;(displayln "done")
    SOLUTION
      (define expected-time 40)

      (define (remaining-time elapsed)
        (- expected-time elapsed))

      (define (preparation-time layers)
        (* layers 2))
    SNIPPET
  end

  def test_two_fer_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #lang racket/base

      ;; The sentence
      (define (two-fer [name "you"])
        (string-append "One for " name ", one for me.")) ; done



      (define (shout text)
        (string-upcase text))
    SOLUTION
      (define (two-fer [name "you"])
        (string-append "One for " name ", one for me."))

      (define (shout text)
        (string-upcase text))
    SNIPPET
  end

  def test_leap_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #lang racket
      ;;; Leap years
      (provide leap-year?)
      (require racket/math)

      (define (divisible? number divisor) ; helper
        (zero? (modulo number divisor)))

      #| The rule
         #| nested |# |#
      (define (leap-year? year)
        (and (divisible? year 4)
             (or (not (divisible? year 100))
                 (divisible? year 400))))
    SOLUTION
      (define (divisible? number divisor)
        (zero? (modulo number divisor)))

      (define (leap-year? year)
        (and (divisible? year 4)
             (or (not (divisible? year 100))
                 (divisible? year 400))))
    SNIPPET
  end
end
