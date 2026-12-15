require "test_helper"

class SchemeRepresentationRulesTest < RosettaTest
  track "scheme"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      (define (add-one count)
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      (define (add left right)
        ; Adds the numbers
        #| and returns the sum |#
        (+ left right)) ; the sum
    SOLUTION
      (define (add left right) (+ left right))
    SAME
  end

  def test_drops_datum_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      (define (show count) #;(display count) count)
    SOLUTION
      (define (show count) count)
    SAME
  end

  def test_drops_define_module
    assert_same_representation <<~SOLUTION, <<~SAME
      (define-module (counter) #:export (count))
      (define count 1)
    SOLUTION
      (define count 1)
    SAME
  end

  def test_drops_exports_in_libraries
    assert_same_representation <<~SOLUTION, <<~SAME
      (library (counter) (export count) (import (rnrs)) (define count 1))
    SOLUTION
      (library (counter) (define count 1))
    SAME
  end

  def test_drops_imports_in_begin
    assert_same_representation <<~SOLUTION, <<~SAME
      (begin (import (rnrs)) (define count 1))
    SOLUTION
      (begin (define count 1))
    SAME
  end

  def test_drops_imports_in_define_library
    assert_same_representation <<~SOLUTION, <<~SAME
      (define-library (counter) (export count) (import (scheme base)) (begin (define count 1)))
    SOLUTION
      (define-library (counter) (begin (define count 1)))
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      (import (rnrs))
      (define count 1)
    SOLUTION
      (define count 1)
    SAME
  end

  def test_drops_use_modules
    assert_same_representation <<~SOLUTION, <<~SAME
      (use-modules (srfi srfi-1))
      (define count 1)
    SOLUTION
      (define count 1)
    SAME
  end

  def test_keeps_an_escaped_backslash_apart_from_a_tab_escape
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      (display "\"\\t\"")
    SOLUTION
      (display "\t")
    DIFFERENT
  end

  def test_keeps_booleans_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list #t)
    SOLUTION
      (list #f)
    DIFFERENT
  end

  def test_keeps_case_of_other_characters
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      (display #\A)
    SOLUTION
      (display #\a)
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~'DIFFERENT'
      (display "a")
    SOLUTION
      (display #\a)
    DIFFERENT
  end

  def test_keeps_exact_floats_apart_from_floats
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (+ count #e1.5)
    SOLUTION
      (+ count 1.5)
    DIFFERENT
  end

  def test_keeps_export_used_as_a_variable
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define (show count) (list 1 export count))
    SOLUTION
      (define (show count))
    DIFFERENT
  end

  def test_keeps_exports_in_quasiquotes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define (show items) `(export ,items))
    SOLUTION
      (define (show items) `(export ,items ,items))
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (+ count 1.0)
    SOLUTION
      (+ count 1)
    DIFFERENT
  end

  def test_keeps_import_used_as_a_variable
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define (show count) (list 1 import count))
    SOLUTION
      (define (show count))
    DIFFERENT
  end

  def test_keeps_imports_in_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define (show) (list (import 1)))
    SOLUTION
      (define (show) (list (import 2)))
    DIFFERENT
  end

  def test_keeps_lists_apart_from_vectors
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list '(1 2))
    SOLUTION
      (list #(1 2))
    DIFFERENT
  end

  def test_keeps_literals_of_macros
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define-syntax check (syntax-rules (then) ((_ test then result) (if test result #f))))
    SOLUTION
      (define-syntax check (syntax-rules (else) ((_ test else result) (if test result #f))))
    DIFFERENT
  end

  def test_keeps_nested_lists_apart_from_flat_ones
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list (list count))
    SOLUTION
      (list list count)
    DIFFERENT
  end

  def test_keeps_nil_apart_from_false
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list #nil)
    SOLUTION
      (list #f)
    DIFFERENT
  end

  def test_keeps_nil_apart_from_the_symbol_nil
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list #nil)
    SOLUTION
      (list nil)
    DIFFERENT
  end

  def test_keeps_pairs_apart_from_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list '(1 . 2))
    SOLUTION
      (list '(1 2))
    DIFFERENT
  end

  def test_keeps_quoted_imports
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (define (show) '(import (rnrs)))
    SOLUTION
      (define (show) '(import (srfi)))
    DIFFERENT
  end

  def test_keeps_quoted_symbols_apart_from_plain_ones
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list 'count)
    SOLUTION
      (list count)
    DIFFERENT
  end

  def test_keeps_ratios_apart_from_floats
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (+ count 1/2)
    SOLUTION
      (+ count 0.5)
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (display "hello")
    SOLUTION
      (display "bye")
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      (display "a\tb")
    SOLUTION
      (display "a	b")
    DIFFERENT
  end
end
