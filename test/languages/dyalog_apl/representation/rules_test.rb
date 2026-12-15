require "test_helper"

class DyalogAplRepresentationRulesTest < RosettaTest
  track "dyalog-apl"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      Leap←{≠/0=4 100 400|⍵
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      Total←{
          ⍝ Adds up the items
          +/⍵ ⍝ The sum
      }
    SOLUTION
      Total←{+/⍵}
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      Total ← { +/ ⍵ }
    SOLUTION
      Total←{+/⍵}
    SAME
  end

  def test_ignores_test_files
    solution = { "Leap.aplf" => <<~LEAP }
      Leap←{≠/0=4 100 400|⍵}
    LEAP
    same = { "Leap.aplf" => <<~LEAP, "Leap_tests.apln" => <<~LEAP_TESTS }
      Leap←{≠/0=4 100 400|⍵}
    LEAP
      :Namespace Leap_tests
          test_a←{1 Expect Leap 2000}
      :EndNamespace
    LEAP_TESTS
    assert_same_representation solution, same
  end

  def test_keeps_locals_apart
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
 result←left Total items
 result←items
    SOLUTION
 result←left Total items;left
 result←items
    DIFFERENT
  end

  def test_keeps_nested_names_in_a_destructuring_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (first (second third))←items
    SOLUTION
      (first second third)←items
    DIFFERENT
  end

  def test_keeps_the_order_of_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Take←{⍺+⍵}
    SOLUTION
      Take←{⍵+⍺}
    DIFFERENT
  end
end
