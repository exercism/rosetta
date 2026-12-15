require "test_helper"

class SchemeRepresentationEquivalentsTest < RosettaTest
  track "scheme"

  def test_ignores_a_decimal_prefix
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count #d10)
    SOLUTION
      (+ count 10)
    SAME
  end

  def test_ignores_a_plus_sign_on_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count +7)
    SOLUTION
      (+ count 7)
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count #b101)
    SOLUTION
      (+ count 5)
    SAME
  end

  def test_ignores_case_of_character_names
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      (display #\Space)
    SOLUTION
      (display #\space)
    SAME
  end

  def test_ignores_case_of_the_newline_character
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      (display #\NEWLINE)
    SOLUTION
      (display #\newline)
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count 1e3)
    SOLUTION
      (+ count 1000.0)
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
      (define (add left right)
        (+ left right))
    SOLUTION
      (define (add left right) (+ left right))
    SAME
  end

  def test_ignores_long_boolean_names
    assert_same_representation <<~SOLUTION, <<~SAME
      (list #true #false)
    SOLUTION
      (list #t #f)
    SAME
  end

  def test_ignores_newline_escapes_in_strings
    assert_same_representation <<~'SOLUTION', <<~SAME
      (display "a\nb")
    SOLUTION
      (display "a
      b")
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count #o17)
    SOLUTION
      (+ count 15)
    SAME
  end

  def test_ignores_square_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      (let ([count 1]) count)
    SOLUTION
      (let ((count 1)) count)
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count 1.50)
    SOLUTION
      (+ count 1.5)
    SAME
  end

  def test_treats_quasiquote_as_a_list
    assert_same_representation <<~SOLUTION, <<~SAME
      (list `(count ,items ,@others))
    SOLUTION
      (list (quasiquote (count (unquote items) (unquote-splicing others))))
    SAME
  end

  def test_treats_quote_as_a_list
    assert_same_representation <<~SOLUTION, <<~SAME
      (list 'count)
    SOLUTION
      (list (quote count))
    SAME
  end

  def test_treats_quoted_empty_lists_as_a_list
    assert_same_representation <<~SOLUTION, <<~SAME
      (list '())
    SOLUTION
      (list (quote ()))
    SAME
  end

  def test_treats_syntax_quote_as_a_list
    assert_same_representation <<~SOLUTION, <<~SAME
      (list #'count)
    SOLUTION
      (list (syntax count))
    SAME
  end
end
