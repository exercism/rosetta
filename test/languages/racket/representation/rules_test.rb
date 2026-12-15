require "test_helper"

class RacketRepresentationRulesTest < RosettaTest
  track "racket"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      (define (add-one count) "count)
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      (define (add left right)
        ;; Adds the numbers
        #| and returns the sum |#
        (+ left right)) ; the sum
    SOLUTION
      (define (add left right) (+ left right))
    SAME
  end

  def test_drops_datum_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      (define (show count) #;(displayln count) count)
    SOLUTION
      (define (show count) count)
    SAME
  end

  def test_drops_require_typed
    assert_same_representation <<~SOLUTION, <<~SAME
      (require/typed racket/list [first (-> (Listof Integer) Integer)])
      (define count 1)
    SOLUTION
      (define count 1)
    SAME
  end

  def test_drops_require_with_only_in
    assert_same_representation <<~SOLUTION, <<~SAME
      (require racket/list (only-in racket/string string-join))
      (define count 1)
    SOLUTION
      (define count 1)
    SAME
  end

  def test_drops_requires_in_begin_for_syntax
    assert_same_representation <<~SOLUTION, <<~SAME
      (begin-for-syntax (require racket/list))
    SOLUTION
      (begin-for-syntax)
    SAME
  end

  def test_drops_requires_in_begin
    assert_same_representation <<~SOLUTION, <<~SAME
      (begin (require racket/list) (define count 1))
    SOLUTION
      (begin (define count 1))
    SAME
  end

  def test_drops_requires_in_module_plus
    assert_same_representation <<~SOLUTION, <<~SAME
      (module+ test (require rackunit) (check-equal? 1 1))
    SOLUTION
      (module+ test (check-equal? 1 1))
    SAME
  end

  def test_drops_requires_in_module_star
    assert_same_representation <<~SOLUTION, <<~SAME
      (module* main #f (require racket/list) (define count 1))
    SOLUTION
      (module* main #f (define count 1))
    SAME
  end

  def test_drops_requires_in_modules
    assert_same_representation <<~SOLUTION, <<~SAME
      (module counter racket (require racket/list) (define count 1))
    SOLUTION
      (module counter racket (define count 1))
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      (require racket/list)
      (define count 1)
    SOLUTION
      (define count 1)
    SAME
  end

  def test_keeps_booleans_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list #t)
    SOLUTION
      (list #f)
    DIFFERENT
  end

  def test_keeps_byte_strings_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (display "abc")
    SOLUTION
      (display #"abc")
    DIFFERENT
  end

  def test_keeps_case_of_characters
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      (list #\a)
    SOLUTION
      (list #\A)
    DIFFERENT
  end

  def test_keeps_dotted_pairs_apart_from_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list '(1 . 2))
    SOLUTION
      (list '(1 2))
    DIFFERENT
  end

  def test_keeps_eq_apart_from_equal
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define (same? count) (eq? count 1))
    SOLUTION
      (define (same? count) (equal? count 1))
    DIFFERENT
  end

  def test_keeps_exact_floats_apart_from_floats
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (+ count #e1.5)
    SOLUTION
      (+ count 1.5)
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (+ count 1.0)
    SOLUTION
      (+ count 1)
    DIFFERENT
  end

  def test_keeps_hash_kinds_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list #hash((a . 1)))
    SOLUTION
      (list #hasheq((a . 1)))
    DIFFERENT
  end

  def test_keeps_nested_lists_apart_from_flat_ones
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list (list count))
    SOLUTION
      (list list count)
    DIFFERENT
  end

  def test_keeps_quoted_forms_as_data
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list '(define count 1))
    SOLUTION
      (list '(define total 1))
    DIFFERENT
  end

  def test_keeps_quoted_requires
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define (show) '(require racket/list))
    SOLUTION
      (define (show) '(require racket/string))
    DIFFERENT
  end

  def test_keeps_quoted_symbols_apart_from_plain_ones
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list 'count)
    SOLUTION
      (list count)
    DIFFERENT
  end

  def test_keeps_regular_expression_kinds_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (regexp-match #rx"a+" text)
    SOLUTION
      (regexp-match #px"a+" text)
    DIFFERENT
  end

  def test_keeps_require_used_as_a_variable
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define (show count) (list 1 require count))
    SOLUTION
      (define (show count) (list 1 count))
    DIFFERENT
  end

  def test_keeps_requires_in_syntax_quotes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define (show) #'(require count))
    SOLUTION
      (define (show) #'(require total))
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (display "hello")
    SOLUTION
      (display "bye")
    DIFFERENT
  end

  def test_keeps_symbols_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (display "count")
    SOLUTION
      (display count)
    DIFFERENT
  end

  def test_keeps_the_language_line
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      #lang racket
      (define count 1)
    SOLUTION
      #lang racket/base
      (define count 1)
    DIFFERENT
  end

  def test_keeps_the_order_of_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define (subtract left right) (- left right))
    SOLUTION
      (define (subtract left right) (- right left))
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      (display "\u0041")
    SOLUTION
      (display "\\u0041")
    DIFFERENT
  end
end
