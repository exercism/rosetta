require "test_helper"

class LFERepresentationEquivalentsTest < RosettaTest
  track "lfe"

  def test_ignores_backquote_marks
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun pair (left right) `(,left ,@right))
    SOLUTION
      (defun pair (left right) (backquote ((comma left) (comma-at right))))
    SAME
  end

  def test_ignores_bars_around_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun status () (quote |ok|))
    SOLUTION
      (defun status () (quote ok))
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun limit () #b11)
    SOLUTION
      (defun limit () 3)
    SAME
  end

  def test_ignores_binary_string_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun bytes () #"abc")
    SOLUTION
      (defun bytes () #B("abc"))
    SAME
  end

  def test_ignores_character_spelling
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      (defun letter () #\x41;)
    SOLUTION
      (defun letter () #\A)
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun rate () 1.0e3)
    SOLUTION
      (defun rate () 1000.0)
    SAME
  end

  def test_ignores_function_reference_marks
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun adder () #'add/2)
    SOLUTION
      (defun adder () (function add 2))
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun limit () #x1F)
    SOLUTION
      (defun limit () 31)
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

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun limit () #o17)
    SOLUTION
      (defun limit () 15)
    SAME
  end

  def test_ignores_quote_marks_on_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun items () '(1 2))
    SOLUTION
      (defun items () (quote (1 2)))
    SAME
  end

  def test_ignores_quote_marks
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun status () 'ok)
    SOLUTION
      (defun status () (quote ok))
    SAME
  end

  def test_ignores_radix_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun limit () #16rFF)
    SOLUTION
      (defun limit () 255)
    SAME
  end

  def test_ignores_remote_function_reference_marks
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun mapper () #'lists:map/2)
    SOLUTION
      (defun mapper () (function lists map 2))
    SAME
  end

  def test_ignores_square_brackets_in_bindings
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun double (count) (let ((twice (* count 2))) twice))
    SOLUTION
      (defun double (count) (let [(twice (* count 2))] twice))
    SAME
  end

  def test_ignores_square_brackets_in_clauses
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun check (result) (case result ((tuple (quote ok) value) value) (_ 0)))
    SOLUTION
      (defun check (result) (case result [(tuple (quote ok) value) value] [_ 0]))
    SAME
  end

  def test_ignores_square_brackets_in_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun add (left right) (+ left right))
    SOLUTION
      (defun add [left right] (+ left right))
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      (defun greeting () "hello\nworld")
    SOLUTION
      (defun greeting () "hello
      world")
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      (defun rate () 1.50)
    SOLUTION
      (defun rate () 1.5)
    SAME
  end
end
