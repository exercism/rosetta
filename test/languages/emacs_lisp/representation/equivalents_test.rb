require "test_helper"

class EmacsLispRepresentationEquivalentsTest < RosettaTest
  track "emacs-lisp"

  def test_ignores_a_missing_zero_before_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      (list .5)
    SOLUTION
      (list 0.5)
    SAME
  end

  def test_ignores_a_plus_sign_on_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (list +7)
    SOLUTION
      (list 7)
    SAME
  end

  def test_ignores_a_quoted_empty_list
    assert_same_representation <<~SOLUTION, <<~SAME
      (list '())
    SOLUTION
      (list 'nil)
    SAME
  end

  def test_ignores_a_trailing_dot_on_integers
    assert_same_representation <<~SOLUTION, <<~SAME
      (list 1.)
    SOLUTION
      (list 1)
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (list #b11)
    SOLUTION
      (list 3)
    SAME
  end

  def test_ignores_escaped_brackets_in_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      (list ?\()
    SOLUTION
      (list ?()
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      (list 1e3)
    SOLUTION
      (list 1000.0)
    SAME
  end

  def test_ignores_hex_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      (list ?\x41)
    SOLUTION
      (list ?A)
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (list #x1F)
    SOLUTION
      (list 31)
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

  def test_ignores_line_continuations_in_strings
    assert_same_representation <<~'SOLUTION', <<~SAME
      (list "a\
      b")
    SOLUTION
      (list "ab")
    SAME
  end

  def test_ignores_newline_escapes_in_strings
    assert_same_representation <<~'SOLUTION', <<~SAME
      (list "a\nb")
    SOLUTION
      (list "a
      b")
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (list #o17)
    SOLUTION
      (list 15)
    SAME
  end

  def test_ignores_radix_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (list #24r1k)
    SOLUTION
      (list 44)
    SAME
  end

  def test_ignores_the_empty_list
    assert_same_representation <<~SOLUTION, <<~SAME
      (list ())
    SOLUTION
      (list nil)
    SAME
  end

  def test_ignores_the_space_character_spelling
    assert_same_representation <<~'SOLUTION', <<~SAME
      (list ?\s)
    SOLUTION
      (list ? )
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      (list 1.50)
    SOLUTION
      (list 1.5)
    SAME
  end

  def test_treats_function_quote_as_a_list
    assert_same_representation <<~SOLUTION, <<~SAME
      (mapcar #'car items)
    SOLUTION
      (mapcar (function car) items)
    SAME
  end

  def test_treats_quote_as_a_list
    assert_same_representation <<~SOLUTION, <<~SAME
      (list 'count)
    SOLUTION
      (list (quote count))
    SAME
  end
end
