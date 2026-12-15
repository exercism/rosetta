require "test_helper"

class EmacsLispRepresentationRulesTest < RosettaTest
  track "emacs-lisp"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      (defun add-one (count) (+ count 1)
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun add (left right)
        ;; Adds the numbers
        (+ left right)) ; the sum
    SOLUTION
      (defun add (left right) (+ left right))
    SAME
  end

  def test_drops_require_with_optional_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      (require 'subr-x nil t)
      (defun run () 1)
    SOLUTION
      (defun run () 1)
    SAME
  end

  def test_drops_requires_in_eval_and_compile
    assert_same_representation <<~SOLUTION, <<~SAME
      (eval-and-compile (require 'cl-lib))
    SOLUTION
      (eval-and-compile)
    SAME
  end

  def test_drops_requires_in_eval_when_compile
    assert_same_representation <<~SOLUTION, <<~SAME
      (eval-when-compile (require 'cl-lib))
    SOLUTION
      (eval-when-compile)
    SAME
  end

  def test_drops_requires_in_progn
    assert_same_representation <<~SOLUTION, <<~SAME
      (progn (require 'subr-x) (defun run () 1))
    SOLUTION
      (progn (defun run () 1))
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      (require 'cl-lib)
      (defun run () 1)
    SOLUTION
      (defun run () 1)
    SAME
  end

  def test_keeps_a_quoted_nil_apart_from_nil
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list 'nil)
    SOLUTION
      (list nil)
    DIFFERENT
  end

  def test_keeps_backquote_apart_from_quote
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list `(count ,count))
    SOLUTION
      (list '(count count))
    DIFFERENT
  end

  def test_keeps_case_of_symbols
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list Abc)
    SOLUTION
      (list abc)
    DIFFERENT
  end

  def test_keeps_characters_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list ?a)
    SOLUTION
      (list 97)
    DIFFERENT
  end

  def test_keeps_characters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list ?a)
    SOLUTION
      (list ?b)
    DIFFERENT
  end

  def test_keeps_characters_with_modifiers
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      (list ?\C-a)
    SOLUTION
      (list ?a)
    DIFFERENT
  end

  def test_keeps_escaped_quotes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      (list "say \"hi\"")
    SOLUTION
      (list "say hi")
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list 1.0)
    SOLUTION
      (list 1)
    DIFFERENT
  end

  def test_keeps_lists_apart_from_vectors
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list [1 2])
    SOLUTION
      (list '(1 2))
    DIFFERENT
  end

  def test_keeps_negative_zero_apart_from_zero
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list -0.0)
    SOLUTION
      (list 0.0)
    DIFFERENT
  end

  def test_keeps_quote_apart_from_function_quote
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list 'car)
    SOLUTION
      (list #'car)
    DIFFERENT
  end

  def test_keeps_quoted_requires
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun show () '(require cl-lib))
    SOLUTION
      (defun show () '(require subr-x))
    DIFFERENT
  end

  def test_keeps_require_used_as_a_variable
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun show (count) (list 1 require count))
    SOLUTION
      (defun show (count))
    DIFFERENT
  end

  def test_keeps_requires_in_macros
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defmacro load (name) `(require ,name))
    SOLUTION
      (defmacro load (name) `(require ,name ,name))
    DIFFERENT
  end

  def test_keeps_requires_inside_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun show () (require 'cl-lib) 1)
    SOLUTION
      (defun show () (require 'subr-x) 1)
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list "hello")
    SOLUTION
      (list "bye")
    DIFFERENT
  end

  def test_keeps_symbols_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list "count")
    SOLUTION
      (list 'count)
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      (list "a\eb")
    SOLUTION
      (list "a\\eb")
    DIFFERENT
  end

  def test_keeps_unquote_apart_from_unquote_splice
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list `(count ,items))
    SOLUTION
      (list `(count ,@items))
    DIFFERENT
  end

  def test_keeps_the_order_of_forms
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defvar left 1)
      (defvar right 2)
    SOLUTION
      (defvar right 2)
      (defvar left 1)
    DIFFERENT
  end
end
