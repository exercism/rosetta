require "test_helper"

class CSharpRepresentationStringsTest < RosettaTest
  track "csharp"

  def test_ignores_escapes_of_ordinary_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      var letters = "\x41\u0042\U00000043";
    SOLUTION
      var letters = "ABC";
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      var text = "a\tb";
    SOLUTION
      var text = "a	b";
    SAME
  end

  def test_ignores_verbatim_strings
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      var path = @"C:\temp\""new""";
    SOLUTION
      var path = "C:\\temp\\\"new\"";
    SAME
  end

  def test_keeps_half_surrogate_escapes_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      var text = "\uD83D";
    SOLUTION
      var text = @"\uD83D";
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var text = "a b";
    SOLUTION
      var text = "ab";
    DIFFERENT
  end

  def test_treats_string_types_as_the_keyword
    assert_same_representation <<~SOLUTION, <<~SAME
      public class Basket
      {
          private String label;
      }
    SOLUTION
      public class Basket
      {
          private string label;
      }
    SAME
  end

  def test_writes_string_calls_with_the_keyword
    assert_same_representation <<~SOLUTION, <<~SAME
      public static string Join(string[] words) => String.Join(",", words);
    SOLUTION
      public static string Join(string[] words) => string.Join(",", words);
    SAME
  end
end
