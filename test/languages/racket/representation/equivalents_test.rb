require "test_helper"

class RacketRepresentationEquivalentsTest < RosettaTest
  track "racket"

  def test_ignores_a_missing_zero_after_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count 1.)
    SOLUTION
      (+ count 1.0)
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count #b11)
    SOLUTION
      (+ count 3)
    SAME
  end

  def test_ignores_case_of_booleans
    assert_same_representation <<~SOLUTION, <<~SAME
      (list #T #F)
    SOLUTION
      (list #t #f)
    SAME
  end

  def test_ignores_character_name_aliases
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      (list #\linefeed)
    SOLUTION
      (list #\newline)
    SAME
  end

  def test_ignores_curly_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      (let {[count 1]} count)
    SOLUTION
      (let ((count 1)) count)
    SAME
  end

  def test_ignores_escaped_quotes_in_here_strings
    assert_same_representation <<~SOLUTION, <<~'SAME'
      (display #<<END
      say "hi"
      END
      )
    SOLUTION
      (display "say \"hi\"")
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

  def test_ignores_octal_characters
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      (list #\101)
    SOLUTION
      (list #\A)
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

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      (display "a\tb\n")
    SOLUTION
      (display "a	b
      ")
    SAME
  end

  def test_ignores_the_lowest_terms_of_ratios
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count 2/4)
    SOLUTION
      (+ count 1/2)
    SAME
  end

  def test_ignores_the_null_character_spelling
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      (list #\null)
    SOLUTION
      (list #\nul)
    SAME
  end

  def test_ignores_the_space_character_spelling
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      (list #\space)
    SOLUTION
      (list #\ )
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count 1.50)
    SOLUTION
      (+ count 1.5)
    SAME
  end

  def test_ignores_unicode_characters
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      (list #\u0041)
    SOLUTION
      (list #\A)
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

  def test_treats_ratios_of_whole_numbers_as_integers
    assert_same_representation <<~SOLUTION, <<~SAME
      (+ count 4/2)
    SOLUTION
      (+ count 2)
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
