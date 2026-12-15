require "test_helper"

class DartRepresentationStringsTest < RosettaTest
  track "dart"

  def test_ignores_a_blank_first_line_in_triple_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      String greeting = '''
      hello''';
    SOLUTION
      String greeting = 'hello';
    SAME
  end

  def test_ignores_braced_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      String letter = '\u{41}';
    SOLUTION
      String letter = 'A';
    SAME
  end

  def test_ignores_braces_around_interpolated_names
    assert_same_representation <<~SOLUTION, <<~SAME
      String greet(String name) => 'Hello, $name!';
    SOLUTION
      String greet(String name) => 'Hello, ${name}!';
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      String note = 'it\'s';
    SOLUTION
      String note = "it's";
    SAME
  end

  def test_ignores_hex_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      String letter = '\x41';
    SOLUTION
      String letter = 'A';
    SAME
  end

  def test_ignores_quote_style_in_adjacent_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      String greeting = 'hel' "lo";
    SOLUTION
      String greeting = 'hel'   'lo';
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      String greeting = 'hello';
    SOLUTION
      String greeting = "hello";
    SAME
  end

  def test_ignores_raw_strings
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      String pattern = r'a\n';
    SOLUTION
      String pattern = 'a\\n';
    SAME
  end

  def test_ignores_triple_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      String greeting = '''hello''';
    SOLUTION
      String greeting = 'hello';
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      String letter = '\u0041';
    SOLUTION
      String letter = 'A';
    SAME
  end

  def test_keeps_interpolated_names_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      String greet(String first, String second) => 'Hello, $first!';
    SOLUTION
      String greet(String first, String second) => 'Hello, $second!';
    DIFFERENT
  end

  def test_keeps_interpolation_apart_from_raw_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      String greet(String name) => 'Hello, $name!';
    SOLUTION
      String greet(String name) => r'Hello, $name!';
    DIFFERENT
  end

  def test_keeps_neighbouring_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      String greeting = 'hel' 'lo';
    SOLUTION
      String greeting = 'hello';
    DIFFERENT
  end

  def test_keeps_raw_strings_apart_from_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      String pattern = 'a\n';
    SOLUTION
      String pattern = r'a\n';
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      String greeting = 'hello';
    SOLUTION
      String greeting = 'world';
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      String letter = '\a';
    SOLUTION
      String letter = 'a';
    DIFFERENT
  end
end
