require "test_helper"

class PharoSmalltalkRepresentationLiteralsTest < RosettaTest
  track "pharo-smalltalk"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      Palette >> white [
      	^ 2r11
      ]
    SOLUTION
      Palette >> white [
      	^ 3
      ]
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      Shop >> price [
      	^ 1.0e3
      ]
    SOLUTION
      Shop >> price [
      	^ 1000.0
      ]
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      Palette >> white [
      	^ 16r1F
      ]
    SOLUTION
      Palette >> white [
      	^ 31
      ]
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      Palette >> white [
      	^ 8r17
      ]
    SOLUTION
      Palette >> white [
      	^ 15
      ]
    SAME
  end

  def test_ignores_quotes_around_symbols_in_headers
    assert_same_representation <<~SOLUTION, <<~SAME
      Class {
      	#name : #Greeter,
      	#superclass : #Object
      }
    SOLUTION
      Class {
      	#name : #'Greeter',
      	#superclass : #'Object'
      }
    SAME
  end

  def test_ignores_quotes_around_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      Greeter >> greet [
      	^ #hello
      ]
    SOLUTION
      Greeter >> greet [
      	^ #'hello'
      ]
    SAME
  end

  def test_ignores_the_hash_on_nested_literal_arrays
    assert_same_representation <<~SOLUTION, <<~SAME
      Grid >> cells [
      	^ #(#(1 2) #(3 4))
      ]
    SOLUTION
      Grid >> cells [
      	^ #((1 2) (3 4))
      ]
    SAME
  end

  def test_ignores_the_hash_on_selectors_in_literal_arrays
    assert_same_representation <<~SOLUTION, <<~SAME
      Greeter >> selectors [
      	^ #(#at:put: #+)
      ]
    SOLUTION
      Greeter >> selectors [
      	^ #(at:put: +)
      ]
    SAME
  end

  def test_ignores_the_hash_on_words_in_literal_arrays
    assert_same_representation <<~SOLUTION, <<~SAME
      Greeter >> words [
      	^ #(#hello #world)
      ]
    SOLUTION
      Greeter >> words [
      	^ #(hello world)
      ]
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      Shop >> price [
      	^ 1.50
      ]
    SOLUTION
      Shop >> price [
      	^ 1.5
      ]
    SAME
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Greeter >> initial [
      	^ $a
      ]
    SOLUTION
      Greeter >> initial [
      	^ 'a'
      ]
    DIFFERENT
  end

  def test_keeps_escaped_quotes_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Greeter >> greet [
      	^ 'it''s'
      ]
    SOLUTION
      Greeter >> greet [
      	^ 'its'
      ]
    DIFFERENT
  end

  def test_keeps_exponent_integers_apart_from_floats
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Shop >> price [
      	^ 1e10
      ]
    SOLUTION
      Shop >> price [
      	^ 10000000000.0
      ]
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Shop >> price [
      	^ 1
      ]
    SOLUTION
      Shop >> price [
      	^ 1.0
      ]
    DIFFERENT
  end

  def test_keeps_scaled_decimals_apart_from_floats
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Shop >> price [
      	^ 1.5s2
      ]
    SOLUTION
      Shop >> price [
      	^ 1.5
      ]
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Greeter >> greet [
      	^ 'Hello'
      ]
    SOLUTION
      Greeter >> greet [
      	^ 'Goodbye'
      ]
    DIFFERENT
  end

  def test_keeps_symbols_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Greeter >> greet [
      	^ #hello
      ]
    SOLUTION
      Greeter >> greet [
      	^ 'hello'
      ]
    DIFFERENT
  end

  def test_keeps_symbols_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Greeter >> status [
      	^ #ok
      ]
    SOLUTION
      Greeter >> status [
      	^ #error
      ]
    DIFFERENT
  end

  def test_keeps_true_apart_from_the_symbol_true
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Greeter >> flags [
      	^ #(true)
      ]
    SOLUTION
      Greeter >> flags [
      	^ #(#true)
      ]
    DIFFERENT
  end
end
