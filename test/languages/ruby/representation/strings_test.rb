require "test_helper"

class RubyRepresentationStringsTest < RosettaTest
  track "ruby"

  def test_ignores_capital_w_word_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      colors = %W(red green)
    SOLUTION
      colors = %w(red green)
    SAME
  end

  def test_ignores_character_literals
    assert_same_representation <<~SOLUTION, <<~SAME
      letter = ?a
    SOLUTION
      letter = "a"
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = 'it\'s'
    SOLUTION
      text = "it's"
    SAME
  end

  def test_ignores_heredoc_indentation
    assert_same_representation <<~SOLUTION, <<~'SAME'
      text = <<~TEXT
        Hello
          world
      TEXT
    SOLUTION
      text = "Hello\n  world\n"
    SAME
  end

  def test_ignores_heredoc_kinds
    assert_same_representation <<~SOLUTION, <<~SAME
      text = <<~TEXT
        Hello
      TEXT
    SOLUTION
      text = <<-TEXT
      Hello
        TEXT
    SAME
  end

  def test_ignores_heredocs
    assert_same_representation <<~SOLUTION, <<~'SAME'
      text = <<~TEXT
        Hello
      TEXT
    SOLUTION
      text = "Hello\n"
    SAME
  end

  def test_ignores_interpolation_in_heredocs
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      text = <<~TEXT
        Hello, #{name}
      TEXT
    SOLUTION
      text = "Hello, #{name}\n"
    SAME
  end

  def test_ignores_percent_capital_q_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting = %Q(Hello)
    SOLUTION
      greeting = "Hello"
    SAME
  end

  def test_ignores_percent_q_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting = %q(Hello)
    SOLUTION
      greeting = "Hello"
    SAME
  end

  def test_ignores_percent_r_regexes
    assert_same_representation <<~SOLUTION, <<~SAME
      pattern = %r{ab+}
    SOLUTION
      pattern = /ab+/
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting = 'Hello'
    SOLUTION
      greeting = "Hello"
    SAME
  end

  def test_ignores_quoted_hash_keys
    assert_same_representation <<~SOLUTION, <<~SAME
      shape = { "sides": 4 }
    SOLUTION
      shape = { sides: 4 }
    SAME
  end

  def test_ignores_quoted_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      kind = :"circle"
    SOLUTION
      kind = :circle
    SAME
  end

  def test_ignores_short_interpolation
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      text = "Hello, #@name"
    SOLUTION
      text = "Hello, #{@name}"
    SAME
  end

  def test_ignores_single_quoted_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      kind = :'two words'
    SOLUTION
      kind = :"two words"
    SAME
  end

  def test_ignores_space_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = "a\sb"
    SOLUTION
      text = "a b"

    SAME
  end

  def test_ignores_spaces_in_interpolation
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      text = "Hello, #{ name }"
    SOLUTION
      text = "Hello, #{name}"
    SAME
  end

  def test_ignores_symbol_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      colors = %i[red green]
    SOLUTION
      colors = [:red, :green]
    SAME
  end

  def test_ignores_two_heredocs_on_one_line
    assert_same_representation <<~SOLUTION, <<~'SAME'
      text = <<~FIRST + <<~SECOND
        Hello
      FIRST
        world
      SECOND
    SOLUTION
      text = "Hello\n" + "world\n"
    SAME
  end

  def test_ignores_word_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      colors = %w[red green]
    SOLUTION
      colors = ["red", "green"]
    SAME
  end

  def test_keeps_escaped_backslashes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text = "\\u0041"
    SOLUTION
      text = "\u0041"
    DIFFERENT
  end

  def test_keeps_escapes_in_single_quotes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text = 'a\nb'
    SOLUTION
      text = "a\nb"
    DIFFERENT
  end

  def test_keeps_hex_escapes_apart_from_characters
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      text = "\x41"
    SOLUTION
      text = "A"
    DIFFERENT
  end

  def test_keeps_neighbouring_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = "Hello, " "world"
    SOLUTION
      text = "Hello, world"
    DIFFERENT
  end

  def test_keeps_private_with_symbols_as_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shop
        def open = 1
        private :open
      end
    SOLUTION
      class Shop
        def open = 1
      end
    DIFFERENT
  end

  def test_keeps_regex_options_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pattern = /ab+/i
    SOLUTION
      pattern = /ab+/

    DIFFERENT
  end

  def test_keeps_single_quoted_heredocs_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text = <<~TEXT
        #{name}
      TEXT
    SOLUTION
      text = <<~'TEXT'
        #{name}
      TEXT
    DIFFERENT
  end

  def test_keeps_string_keys_apart_from_symbol_keys
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      shape = { "sides" => 4 }
    SOLUTION
      shape = { "sides": 4 }
    DIFFERENT
  end

  def test_keeps_symbols_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      kind = :circle
    SOLUTION
      kind = "circle"
    DIFFERENT
  end

  def test_keeps_unicode_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      text = "\u0041"
    SOLUTION
      text = "A"
    DIFFERENT
  end

  def test_keeps_word_lists_apart_from_symbol_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      colors = %w(red green)
    SOLUTION
      colors = %i(red green)
    DIFFERENT
  end
end
