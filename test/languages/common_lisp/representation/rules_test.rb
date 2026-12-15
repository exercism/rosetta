require "test_helper"

class CommonLispRepresentationRulesTest < RosettaTest
  track "common-lisp"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      (defun add-one (count) (+ count 1)
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun add (left right)
        ;; Adds the numbers
        #| and returns the sum |#
        (+ left right)) ; the sum
    SOLUTION
      (defun add (left right) (+ left right))
    SAME
  end

  def test_drops_docstrings_of_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun add-one (count) "Adds one." (+ count 1))
    SOLUTION
      (defun add-one (count) (+ count 1))
    SAME
  end

  def test_drops_docstrings_of_global_variables
    assert_same_representation <<~SOLUTION, <<~SAME
      (defvar *count* 1 "A counter.")
    SOLUTION
      (defvar *count* 1)
    SAME
  end

  def test_drops_export_in_defpackage
    assert_same_representation <<~SOLUTION, <<~SAME
      (defpackage :shop (:export :run))
    SOLUTION
      (defpackage :shop)
    SAME
  end

  def test_drops_exports
    assert_same_representation <<~SOLUTION, <<~SAME
      (export 'run)
      (defun run () 1)
    SOLUTION
      (defun run () 1)
    SAME
  end

  def test_drops_function_forms_around_lambdas
    assert_same_representation <<~SOLUTION, <<~SAME
      (mapcar (function (lambda (item) item)) items)
    SOLUTION
      (mapcar (lambda (item) item) items)
    SAME
  end

  def test_drops_import_from_in_defpackage
    assert_same_representation <<~SOLUTION, <<~SAME
      (defpackage :shop (:import-from :uiop :split-string))
    SOLUTION
      (defpackage :shop)
    SAME
  end

  def test_drops_imports_in_eval_when
    assert_same_representation <<~SOLUTION, <<~SAME
      (eval-when (:compile-toplevel) (require :asdf))
    SOLUTION
      (eval-when (:compile-toplevel))
    SAME
  end

  def test_drops_imports_in_locally
    assert_same_representation <<~SOLUTION, <<~SAME
      (locally (require :asdf) (defun run () 1))
    SOLUTION
      (locally (defun run () 1))
    SAME
  end

  def test_drops_imports_in_macrolet
    assert_same_representation <<~SOLUTION, <<~SAME
      (macrolet ((twice () 2)) (require :asdf))
    SOLUTION
      (macrolet ((twice () 2)))
    SAME
  end

  def test_drops_imports_in_progn
    assert_same_representation <<~SOLUTION, <<~SAME
      (progn (use-package :cl-ppcre) (defun run () 1))
    SOLUTION
      (progn (defun run () 1))
    SAME
  end

  def test_drops_imports_in_symbol_macrolet
    assert_same_representation <<~SOLUTION, <<~SAME
      (symbol-macrolet ((count 1)) (require :asdf))
    SOLUTION
      (symbol-macrolet ((count 1)))
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      (import 'cl-ppcre:split)
      (defun run () 1)
    SOLUTION
      (defun run () 1)
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      (require :asdf)
      (defun run () 1)
    SOLUTION
      (defun run () 1)
    SAME
  end

  def test_drops_the_cl_package
    assert_same_representation <<~SOLUTION, <<~SAME
      (cl:car items)
    SOLUTION
      (car items)
    SAME
  end

  def test_drops_the_common_lisp_package
    assert_same_representation <<~SOLUTION, <<~SAME
      (common-lisp:car items)
    SOLUTION
      (car items)
    SAME
  end

  def test_drops_the_function_mark_before_lambdas
    assert_same_representation <<~SOLUTION, <<~SAME
      (mapcar #'(lambda (item) item) items)
    SOLUTION
      (mapcar (lambda (item) item) items)
    SAME
  end

  def test_drops_use_in_defpackage
    assert_same_representation <<~SOLUTION, <<~SAME
      (defpackage :shop (:use :cl))
    SOLUTION
      (defpackage :shop)
    SAME
  end

  def test_drops_use_package
    assert_same_representation <<~SOLUTION, <<~SAME
      (use-package :cl-ppcre)
      (defun run () 1)
    SOLUTION
      (defun run () 1)
    SAME
  end

  def test_keeps_accessors_apart_from_readers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defclass shape () ((side :accessor side)))
    SOLUTION
      (defclass shape () ((side :reader side)))
    DIFFERENT
  end

  def test_keeps_backquote_apart_from_quote
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      `(count ,count)
    SOLUTION
      '(count count)
    DIFFERENT
  end

  def test_keeps_case_between_bars
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list |Key|)
    SOLUTION
      (list |key|)
    DIFFERENT
  end

  def test_keeps_characters_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      (print #\a)
    SOLUTION
      (print #\b)
    DIFFERENT
  end

  def test_keeps_escaped_quotes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      (print "say \"hi\"")
    SOLUTION
      (print "say hi")
    DIFFERENT
  end

  def test_keeps_exports_in_macros
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defmacro share (name) `(export ,name))
    SOLUTION
      (defmacro share (name) `(export ,name ,name))
    DIFFERENT
  end

  def test_keeps_float_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (+ count 1.0d0)
    SOLUTION
      (+ count 1.0)
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (+ count 1.0)
    SOLUTION
      (+ count 1)
    DIFFERENT
  end

  def test_keeps_imports_inside_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun show (items) (export items))
    SOLUTION
      (defun show (items) (export (list items)))
    DIFFERENT
  end

  def test_keeps_keyword_arguments_of_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (make-array 3 :initial-element 0)
    SOLUTION
      (make-array 3 :element-type 0)
    DIFFERENT
  end

  def test_keeps_loop_verbs_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (loop for item in items collect item)
    SOLUTION
      (loop for item in items sum item)
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (+ count 1)
    SOLUTION
      (+ count 2)
    DIFFERENT
  end

  def test_keeps_optional_defaults_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun greet (&optional (name 1)) name)
    SOLUTION
      (defun greet (&optional (name 2)) name)
    DIFFERENT
  end

  def test_keeps_optional_defaults
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun greet (&optional (name 1)) name)
    SOLUTION
      (defun greet (&optional name) name)
    DIFFERENT
  end

  def test_keeps_other_packages
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (other:car items)
    SOLUTION
      (car items)
    DIFFERENT
  end

  def test_keeps_quoted_forms_apart_from_plain_ones
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (list 'count)
    SOLUTION
      (list count)
    DIFFERENT
  end

  def test_keeps_quoted_imports
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun show () '(import items))
    SOLUTION
      (defun show () '(import entries))
    DIFFERENT
  end

  def test_keeps_read_time_evaluation
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      #.(+ 1 1)
    SOLUTION
      #.(+ 1 2)
    DIFFERENT
  end

  def test_keeps_require_used_as_a_variable
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun show (count) (list 1 require count))
    SOLUTION
      (defun show (count))
    DIFFERENT
  end

  def test_keeps_shadow_in_defpackage
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defpackage :shop (:shadow :count))
    SOLUTION
      (defpackage :shop)
    DIFFERENT
  end

  def test_keeps_specialisers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defmethod area ((shape square)) shape)
    SOLUTION
      (defmethod area ((shape circle)) shape)
    DIFFERENT
  end

  def test_keeps_strings_apart_from_nil_in_bodies
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun greeting () "hello")
    SOLUTION
      (defun greeting () nil)
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (print "hello")
    SOLUTION
      (print "bye")
    DIFFERENT
  end

  def test_keeps_strings_that_come_last_after_a_docstring
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun greeting () "Greets." "hello")
    SOLUTION
      (defun greeting () "Greets." "bye")
    DIFFERENT
  end

  def test_keeps_strings_that_functions_return
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun greeting () "hello")
    SOLUTION
      (defun greeting () "bye")
    DIFFERENT
  end

  def test_keeps_unreadable_objects
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      #<foo>
    SOLUTION
      #<bar>
    DIFFERENT
  end

  def test_keeps_use_in_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (defun show (items) (list (:use 1)))
    SOLUTION
      (defun show (items) (list (:use 2)))
    DIFFERENT
  end

  def test_keeps_when_apart_from_if
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (when ready 1)
    SOLUTION
      (if ready 1)
    DIFFERENT
  end
end
