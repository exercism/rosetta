require "test_helper"

class KotlinRepresentationRulesTest < RosettaTest
  track "kotlin"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      fun add(left: Int =#{' '}
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds
      fun add(left: Int, right: Int) = left + right /* The sum */
      /** Docs */
      val total = 1
    SOLUTION
      fun add(left: Int, right: Int) = left + right
      val total = 1
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import kotlin.math.abs
      import java.time.*

      val count = 1
    SOLUTION
      val count = 1
    SAME
  end

  def test_ignores_a_trailing_semicolon_in_an_enum
    assert_same_representation <<~SOLUTION, <<~SAME
      enum class Colour { RED, BLUE; }
    SOLUTION
      enum class Colour { RED, BLUE }
    SAME
  end

  def test_ignores_backticks_around_names
    assert_same_representation <<~SOLUTION, <<~SAME
      val `count` = 1
    SOLUTION
      val count = 1
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 0b11
    SOLUTION
      val total = 3
    SAME
  end

  def test_ignores_braces_around_a_name_in_a_template
    assert_same_representation <<~SOLUTION, <<~SAME
      val text = "One for ${name}, one for me."
    SOLUTION
      val text = "One for $name, one for me."
    SAME
  end

  def test_ignores_brackets_around_types
    assert_same_representation <<~SOLUTION, <<~SAME
      val count: (Int) = 1
    SOLUTION
      val count: Int = 1
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = (1 + 2)
    SOLUTION
      val total = 1 + 2
    SAME
  end

  def test_ignores_case_of_number_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 1.5F + 1U + 2UL
    SOLUTION
      val total = 1.5f + 1u + 2uL
    SAME
  end

  def test_ignores_character_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      val letter = '\u0041'
    SOLUTION
      val letter = 'A'
    SAME
  end

  def test_ignores_digit_separators_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 1_000L
    SOLUTION
      val total = 1000L
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 1_000
    SOLUTION
      val total = 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 1e3
    SOLUTION
      val total = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 0x10L
    SOLUTION
      val total = 16L
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 0x1F
    SOLUTION
      val total = 31
    SAME
  end

  def test_ignores_raw_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      val text = """you"""
    SOLUTION
      val text = "you"
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      val left = 1; val right = 2;
    SOLUTION
      val left = 1
      val right = 2
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      val text = "\u0041\u0042"
    SOLUTION
      val text = "AB"
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      val items = listOf(1, 2,)
    SOLUTION
      val items = listOf(1, 2)
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 1.50
    SOLUTION
      val total = 1.5
    SAME
  end

  def test_keeps_backslashes_in_raw_strings
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      val text = """\n"""
    SOLUTION
      val text = "\n"
    DIFFERENT
  end

  def test_keeps_braces_around_a_property_in_a_template
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val text = "${person.name}"
    SOLUTION
      val text = "$person.name"
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = (1 + 2) * 3
    SOLUTION
      val total = 1 + 2 * 3
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val letter = 'a'
    SOLUTION
      val letter = "a"
    DIFFERENT
  end

  def test_keeps_characters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val letter = 'a'
    SOLUTION
      val letter = 'b'
    DIFFERENT
  end

  def test_keeps_escaped_dollars_apart_from_templates
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      val text = "\$count"
    SOLUTION
      val text = "$count"
    DIFFERENT
  end

  def test_keeps_floats_apart_from_doubles
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = 1.0
    SOLUTION
      val total = 1.0f
    DIFFERENT
  end

  def test_keeps_fun_interfaces_apart_from_interfaces
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fun interface Shape {
          fun area(): Int
      }
    SOLUTION
      interface Shape {
          fun area(): Int
      }
    DIFFERENT
  end

  def test_keeps_in_apart_from_not_in
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val found = count in items
    SOLUTION
      val found = count !in items
    DIFFERENT
  end

  def test_keeps_is_apart_from_not_is
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val found = value is Int
    SOLUTION
      val found = value !is Int
    DIFFERENT
  end

  def test_keeps_lambdas_with_an_arrow_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val run = { count }
    SOLUTION
      val run = { -> count }
    DIFFERENT
  end

  def test_keeps_longs_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = 1
    SOLUTION
      val total = 1L
    DIFFERENT
  end

  def test_keeps_quotes_at_the_end_of_raw_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val text = """say "hi""""
    SOLUTION
      val text = """say "hi"""
    DIFFERENT
  end

  def test_keeps_round_brackets_apart_from_square_brackets_in_destructuring
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val (left, right) = pair
    SOLUTION
      val [left, right] = pair
    DIFFERENT
  end

  def test_keeps_the_order_of_a_template
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val text = "a$count"
    SOLUTION
      val text = "${count}a"
    DIFFERENT
  end

  def test_keeps_unsigned_longs_apart_from_unsigned_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = 1u
    SOLUTION
      val total = 1uL
    DIFFERENT
  end
end
