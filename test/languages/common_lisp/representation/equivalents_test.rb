require "test_helper"

class CommonLispRepresentationEquivalentsTest < RosettaTest
  track "common-lisp"

  def test_ignores_a_backslash_before_ordinary_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      (print "a\bc")
    SOLUTION
      (print "abc")
    SAME
  end

  def test_ignores_a_plus_sign_on_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count +7)
    SOLUTION
      (+ count 7)
    SAME
  end

  def test_ignores_a_quoted_empty_list
    assert_same_representation <<~SOLUTION, <<~SAME
      (let ((items '())) items)
    SOLUTION
      (let ((items nil)) items)
    SAME
  end

  def test_ignores_a_quoted_nil
    assert_same_representation <<~SOLUTION, <<~SAME
      (let ((items 'nil)) items)
    SOLUTION
      (let ((items nil)) items)
    SAME
  end

  def test_ignores_a_trailing_dot_on_integers
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count 1.)
    SOLUTION
      (+ count 1)
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count #b11)
    SOLUTION
      (+ count 3)
    SAME
  end

  def test_ignores_case_of_keywords
    assert_same_representation <<~SOLUTION, <<~SAME
      (list :Key)
    SOLUTION
      (list :key)
    SAME
  end

  def test_ignores_case
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun Add-One (Count) (+ Count 1))
    SOLUTION
      (defun add-one (count) (+ count 1))
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count 1e3)
    SOLUTION
      (+ count 1000.0)
    SAME
  end

  def test_ignores_hash_before_package_keywords
    assert_same_representation <<~SOLUTION, <<~SAME
      (defpackage #:shop (:shadow #:count))
    SOLUTION
      (defpackage :shop (:shadow :count))
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count #x1F)
    SOLUTION
      (+ count 31)
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun add (left right)
        (+ left right))
    SOLUTION
      (defun add (left right) (+ left right))
    SAME
  end

  def test_ignores_loop_bounds
    assert_same_representation <<~SOLUTION, <<~SAME
      (loop for count from 1 to 10 collect count)
    SOLUTION
      (loop for count from 2 to 20 collect count)
    SAME
  end

  def test_ignores_loop_with_values
    assert_same_representation <<~SOLUTION, <<~SAME
      (loop with total = 0 for item in items do (incf total item))
    SOLUTION
      (loop with total = 1 for item in items do (incf total item))
    SAME
  end

  def test_ignores_nil_as_an_optional_default
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun greet (&optional (name nil)) name)
    SOLUTION
      (defun greet (&optional name) name)
    SAME
  end

  def test_ignores_nil_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      (let ((items NIL)) items)
    SOLUTION
      (let ((items nil)) items)
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count #o17)
    SOLUTION
      (+ count 15)
    SAME
  end

  def test_ignores_the_common_lisp_nickname
    assert_same_representation <<~SOLUTION, <<~SAME
      (list :common-lisp)
    SOLUTION
      (list :cl)
    SAME
  end

  def test_ignores_the_empty_list
    assert_same_representation <<~SOLUTION, <<~SAME
      (let ((items ())) items)
    SOLUTION
      (let ((items nil)) items)
    SAME
  end

  def test_ignores_the_lowest_terms_of_ratios
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count 2/4)
    SOLUTION
      (+ count 1/2)
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count 1.50)
    SOLUTION
      (+ count 1.5)
    SAME
  end

  def test_treats_function_forms_as_marks
    assert_same_representation <<~SOLUTION, <<~SAME
      (mapcar (function first) items)
    SOLUTION
      (mapcar #'first items)
    SAME
  end

  def test_treats_quote_forms_as_marks
    assert_same_representation <<~SOLUTION, <<~SAME
      (list (quote (1 2)))
    SOLUTION
      (list '(1 2))
    SAME
  end

  def test_treats_ratios_of_whole_numbers_as_integers
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count 4/2)
    SOLUTION
      (+ count 2)
    SAME
  end
end
