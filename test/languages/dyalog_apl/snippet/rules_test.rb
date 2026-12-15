require "test_helper"

class DyalogAplSnippetRulesTest < RosettaTest
  track "dyalog-apl"

  def test_code_that_does_not_parse
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Leap←{≠/0=4 100 400|⍵
    SOLUTION
      Leap←{≠/0=4 100 400|⍵
    SNIPPET
  end

  def test_keeps_an_empty_namespace
    solution = { "solution.apln" => <<~SOLUTION }
      :Namespace Shop
          ⍝ Your code goes here
      :EndNamespace
    SOLUTION
    assert_snippet solution, <<~SNIPPET
      :Namespace Shop
      :EndNamespace
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Label←{'⍝ total'}
    SOLUTION
      Label←{'⍝ total'}
    SNIPPET
  end

  def test_keeps_namespace_below_code
    solution = { "solution.apln" => <<~SOLUTION }
      Total←{+/⍵}
      :Namespace Shop
          Double←{2×⍵}
      :EndNamespace
    SOLUTION
    assert_snippet solution, <<~SNIPPET
      Total←{+/⍵}
      :Namespace Shop
          Double←{2×⍵}
      :EndNamespace
    SNIPPET
  end

  def test_removes_comments_inside_namespaces
    solution = { "solution.apln" => <<~SOLUTION }
      :Namespace Shop
          ⍝ Adds up the items
          Total←{+/⍵}
      :EndNamespace
    SOLUTION
    assert_snippet solution, <<~SNIPPET
      Total←{+/⍵}
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Total←{
          ⍝ Adds up the items
          +/⍵ ⍝ The sum
      }
    SOLUTION
      Total←{
          +/⍵
      }
    SNIPPET
  end

  def test_skips_namespace_lines_in_any_case
    solution = { "solution.apln" => <<~SOLUTION }
      :namespace Shop
          Total←{+/⍵}
      :endnamespace
    SOLUTION
    assert_snippet solution, <<~SNIPPET
      Total←{+/⍵}
    SNIPPET
  end

  def test_skips_namespace_lines
    solution = { "solution.apln" => <<~SOLUTION }
      :Namespace Shop
          Total←{+/⍵}
          Double←{2×⍵}
      :EndNamespace
    SOLUTION
    assert_snippet solution, <<~SNIPPET
      Total←{+/⍵}
      Double←{2×⍵}
    SNIPPET
  end

  def test_combines_comments_blank_lines_and_trimming
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ⍝ Leap year check.
      Leap←{
          ⍝ divisible by 4, but not by 100, unless by 400
          ≠/0=4 100 400|⍵ ⍝ odd number of divisors


      }

    SOLUTION
      Leap←{
          ≠/0=4 100 400|⍵

      }
    SNIPPET
  end

  def test_combines_namespace_comments_blank_lines_and_trimming
    solution = { "solution.apln" => <<~SOLUTION }

      :Namespace Scores
          ⍝ Scores of a player.
          Label←{'⍝ best'}   ⍝ the label

          Latest←{
              ⍝ last item
              ⊃⌽⍵


          }
          Best←{⌈/⍵} ⍝ the highest
      :EndNamespace

    SOLUTION
    assert_snippet solution, <<~SNIPPET
      Label←{'⍝ best'}

      Latest←{
          ⊃⌽⍵

      }
      Best←{⌈/⍵}
    SNIPPET
  end

  def test_keeps_code_below_a_namespace_and_removes_comments
    solution = { "solution.apln" => <<~SOLUTION }
      Total←{+/⍵}   ⍝ sum

      :Namespace Shop
          ⍝ Doubles an item.
          Double←{2×⍵}
      :EndNamespace
    SOLUTION
    assert_snippet solution, <<~SNIPPET
      Total←{+/⍵}

      :Namespace Shop
          Double←{2×⍵}
      :EndNamespace
    SNIPPET
  end
end
