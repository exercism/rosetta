require "test_helper"

class UnisonSnippetRulesTest < RosettaTest
  track "unison"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double : Nat -> Nat
      double count = count * 2



      triple : Nat -> Nat
      triple count = count * 3
    SOLUTION
      double : Nat -> Nat
      double count = count * 2

      triple : Nat -> Nat
      triple count = count * 3
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      greeting : Text
      greeting = "a -- b {- c -}"
    SOLUTION
      greeting : Text
      greeting = "a -- b {- c -}"
    SNIPPET
  end

  def test_keeps_use_clauses_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      limit : Nat
      limit = 10

      use List map

      small : [Nat] -> [Nat]
      small items = map (item -> item + limit) items
    SOLUTION
      limit : Nat
      limit = 10

      use List map

      small : [Nat] -> [Nat]
      small items = map (item -> item + limit) items
    SNIPPET
  end

  def test_keeps_use_clauses_inside_definitions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      increment : [Nat] -> [Nat]
      increment items =
        use Nat +
        List.map (item -> item + 1) items
    SOLUTION
      increment : [Nat] -> [Nat]
      increment items =
        use Nat +
        List.map (item -> item + 1) items
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      {- Adds two numbers -}
      add : Nat -> Nat -> Nat
      add left right = left + right
    SOLUTION
      add : Nat -> Nat -> Nat
      add left right = left + right
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add : Nat -> Nat -> Nat
      add left right = left + right -- the sum
    SOLUTION
      add : Nat -> Nat -> Nat
      add left right = left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Adds two numbers
      add : Nat -> Nat -> Nat
      add left right = left + right
    SOLUTION
      add : Nat -> Nat -> Nat
      add left right = left + right
    SNIPPET
  end

  def test_removes_doc_blocks
    assert_snippet <<~SOLUTION, <<~SNIPPET
      {{ Adds two numbers. }}
      add : Nat -> Nat -> Nat
      add left right = left + right
    SOLUTION
      add : Nat -> Nat -> Nat
      add left right = left + right
    SNIPPET
  end

  def test_removes_everything_after_the_fold
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add : Nat -> Nat -> Nat
      add left right = left + right

      ---

      test> check (add 1 2 == 3)
    SOLUTION
      add : Nat -> Nat -> Nat
      add left right = left + right
    SNIPPET
  end

  def test_skips_use
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use List map
      use Nat +

      increment : [Nat] -> [Nat]
      increment items = map (item -> item + 1) items
    SOLUTION
      increment : [Nat] -> [Nat]
      increment items = map (item -> item + 1) items
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      double : Nat -> Nat
      double count = count * 2


    SOLUTION
      double : Nat -> Nat
      double count = count * 2
    SNIPPET
  end

  def test_counting_with_use_clauses_docs_and_tests_below_the_fold
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use List map
      use Nat mod

      {{ How many items there are. }}
      count : [Nat] -> Nat
      count items = List.size items -- the length



      {{ Doubles each item. }}
      doubleAll : [Nat] -> [Nat]
      doubleAll items = map (item -> item * 2) items

      ---

      test> check (count [1, 2] == 2)
    SOLUTION
      count : [Nat] -> Nat
      count items = List.size items

      doubleAll : [Nat] -> [Nat]
      doubleAll items = map (item -> item * 2) items
    SNIPPET
  end

  def test_greeter_with_a_use_clause_inside_a_definition
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Greets a person
      greet : Text -> Text
      greet name = "Hello, " ++ name ++ "!" -- friendly

      shout : Text -> Text
      shout name =
        use Text toUppercase
        toUppercase name ++ "-- loud" -- not a comment
    SOLUTION
      greet : Text -> Text
      greet name = "Hello, " ++ name ++ "!"

      shout : Text -> Text
      shout name =
        use Text toUppercase
        toUppercase name ++ "-- loud"
    SNIPPET
  end

  def test_shapes_with_leading_blank_lines_and_a_fold
    assert_snippet <<~SOLUTION, <<~SNIPPET


      use Nat mod
      use List map

      type Shape = Circle Float | Square Float

      {{ The area of a shape. }}
      area : Shape -> Float
      area = cases
        Circle r -> 3.14 * r * r -- pi
        Square s -> s * s

      ---

      test> check (area (Square 2.0) == 4.0)
    SOLUTION
      type Shape = Circle Float | Square Float

      area : Shape -> Float
      area = cases
        Circle r -> 3.14 * r * r
        Square s -> s * s
    SNIPPET
  end
end
