require "test_helper"

class LFERepresentationRulesTest < RosettaTest
  track "lfe"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      (defun add (left right)
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      ; Adds two numbers
      (defun add (left right)
        (+ left right)) ; the sum
    SOLUTION
      (defun add (left right)
        (+ left right))
    SAME
  end

  def test_drops_file_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      (include-file "maths.lfe")
      (defun add (left right) (+ left right))
    SOLUTION
      (defun add (left right) (+ left right))
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      (defmodule maths
        (export (total 1))
        (import (from lists (sum 1))))
    SOLUTION
      (defmodule maths
        (export (total 1)))
    SAME
  end

  def test_drops_includes_inside_eval_when_compile
    assert_same_representation <<~SOLUTION, <<~SAME
      (eval-when-compile (include-lib "lfe/include/clj.lfe"))
      (defun add (left right) (+ left right))
    SOLUTION
      (eval-when-compile)
      (defun add (left right) (+ left right))
    SAME
  end

  def test_drops_includes_inside_progn
    assert_same_representation <<~SOLUTION, <<~SAME
      (progn (include-lib "lfe/include/clj.lfe"))
      (defun add (left right) (+ left right))
    SOLUTION
      (progn)
      (defun add (left right) (+ left right))
    SAME
  end

  def test_drops_library_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      (include-lib "lfe/include/clj.lfe")
      (defun add (left right) (+ left right))
    SOLUTION
      (defun add (left right) (+ left right))
    SAME
  end

  def test_drops_module_aliases
    assert_same_representation <<~SOLUTION, <<~SAME
      (defmodule maths
        (export (total 1))
        (module-alias (lists l)))
    SOLUTION
      (defmodule maths
        (export (total 1)))
    SAME
  end

  def test_keeps_brackets_around_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun add (left right) (+ left right))
    SOLUTION
      (defun add (left right) (+ (left right)))
    DIFFERENT
  end

  def test_keeps_calls_named_import
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun load (item) (import item))
    SOLUTION
      (defun load (item) (import item item))
    DIFFERENT
  end

  def test_keeps_characters_apart_from_numbers
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      (defun letter () #\a)
    SOLUTION
      (defun letter () 97)
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      (defun letter () "#\\a")
    SOLUTION
      (defun letter () #\a)
    DIFFERENT
  end

  def test_keeps_defun_apart_from_defmacro
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun twice (count) (* count 2))
    SOLUTION
      (defmacro twice (count) (* count 2))
    DIFFERENT
  end

  def test_keeps_exact_equality_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun is-one (count) (=:= count 1))
    SOLUTION
      (defun is-one (count) (== count 1))
    DIFFERENT
  end

  def test_keeps_exports
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defmodule maths
        (export (total 1)))
    SOLUTION
      (defmodule maths)
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun limit () 1)
    SOLUTION
      (defun limit () 1.0)
    DIFFERENT
  end

  def test_keeps_function_references_apart_from_funs
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun adder () #'add/2)
    SOLUTION
      (defun adder () (fun add 2))
    DIFFERENT
  end

  def test_keeps_imports_in_quoted_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun names () '(import (from lists (map 2))))
    SOLUTION
      (defun names () '(import (from lists (map 3))))
    DIFFERENT
  end

  def test_keeps_includes_in_backquoted_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun names () `(include-lib "first"))
    SOLUTION
      (defun names () `(include-lib "second"))
    DIFFERENT
  end

  def test_keeps_let_apart_from_let_star
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun double (count) (let ((twice (* count 2))) twice))
    SOLUTION
      (defun double (count) (let* ((twice (* count 2))) twice))
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun limit () 100)
    SOLUTION
      (defun limit () 1000)
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun next (count) (+ count 1))
    SOLUTION
      (defun next (count) (- count 1))
    DIFFERENT
  end

  def test_keeps_quoted_symbols_apart_from_symbols
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun status () 'ok)
    SOLUTION
      (defun status () ok)
    DIFFERENT
  end

  def test_keeps_quoted_symbols_in_patterns
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun check (result) (case result ((tuple (quote ok) value) value) (_ 0)))
    SOLUTION
      (defun check (result) (case result ((tuple (quote error) value) value) (_ 0)))
    DIFFERENT
  end

  def test_keeps_quoted_tuples_apart_from_tuples
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun pair () '#(left right))
    SOLUTION
      (defun pair () #(left right))
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun greeting () "hello")
    SOLUTION
      (defun greeting () "goodbye")
    DIFFERENT
  end

  def test_keeps_symbols_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun greeting () "hello")
    SOLUTION
      (defun greeting () (quote hello))
    DIFFERENT
  end

  def test_keeps_symbols
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun status () (quote ok))
    SOLUTION
      (defun status () (quote error))
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun remaining (left right) (- left right))
    SOLUTION
      (defun remaining (left right) (- right left))
    DIFFERENT
  end

  def test_keeps_tuples_apart_from_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun wrap (count) (list count))
    SOLUTION
      (defun wrap (count) (tuple count))
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      (defun letter () "\x41;")
    SOLUTION
      (defun letter () "A")
    DIFFERENT
  end

  def test_keeps_wildcards
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun ignore (_) (quote ok))
    SOLUTION
      (defun ignore (item) (quote ok))
    DIFFERENT
  end
end
