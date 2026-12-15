require "test_helper"

class IdrisSnippetRulesTest < RosettaTest
  track "idris"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double : Int -> Int
      double count = count * 2



      triple : Int -> Int
      triple count = count * 3
    SOLUTION
      double : Int -> Int
      double count = count * 2

      triple : Int -> Int
      triple count = count * 3
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      greeting : String
      greeting = "-- hello {- world -}"
    SOLUTION
      greeting : String
      greeting = "-- hello {- world -}"
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      limit : Int
      limit = 10

      import Data.List

      small : List Int -> List Int
      small = filter (< limit)
    SOLUTION
      limit : Int
      limit = 10

      import Data.List

      small : List Int -> List Int
      small = filter (< limit)
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      {- Adds two numbers -}
      add : Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add : Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add : Int -> Int -> Int
      add left right = left + right -- the sum
    SOLUTION
      add : Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Adds two numbers
      add : Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add : Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ||| Adds two numbers
      add : Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add : Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_skips_default_pragma
    assert_snippet <<~SOLUTION, <<~SNIPPET
      %default total

      add : Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add : Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_skips_header_imports_and_pragma_together
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Maths

      import Data.List

      %default total

      export
      add : Int -> Int -> Int
      add left right = left + right
    SOLUTION
      export
      add : Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Data.List
      import public Data.Vect
      import Data.String as S

      evens : List Int -> List Int
      evens = filter even
    SOLUTION
      evens : List Int -> List Int
      evens = filter even
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Maths

      add : Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add : Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      double : Int -> Int
      double count = count * 2


    SOLUTION
      double : Int -> Int
      double count = count * 2
    SNIPPET
  end

  def test_counting_with_header_imports_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Counting

      import Data.List
      import Data.Vect

      %default total

      ||| How many items there are.
      export
      count : List Int -> Nat
      count items = length items -- the length



      {- Doubles each item -}
      doubleAll : List Int -> List Int
      doubleAll = map (* 2)
    SOLUTION
      export
      count : List Int -> Nat
      count items = length items

      doubleAll : List Int -> List Int
      doubleAll = map (* 2)
    SNIPPET
  end

  def test_greeter_with_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Greeter

      import Data.String

      -- Greets a person
      greet : String -> String
      greet name = "Hello, " ++ name ++ "!" -- friendly

      shout : String -> String
      shout name = toUpper name ++ "-- loud {- not a comment -}"
        where
          suffix : String
          suffix = "!"
    SOLUTION
      greet : String -> String
      greet name = "Hello, " ++ name ++ "!"

      shout : String -> String
      shout name = toUpper name ++ "-- loud {- not a comment -}"
        where
          suffix : String
          suffix = "!"
    SNIPPET
  end

  def test_shapes_with_leading_blank_lines_and_a_pragma
    assert_snippet <<~SOLUTION, <<~SNIPPET


      module Shapes

      import Data.List

      %default total

      ||| A shape.
      data Shape = Circle Double | Square Double

      {- The area of a shape -}
      area : Shape -> Double
      area (Circle r) = 3.14 * r * r
      area (Square s) = s * s
    SOLUTION
      data Shape = Circle Double | Square Double

      area : Shape -> Double
      area (Circle r) = 3.14 * r * r
      area (Square s) = s * s
    SNIPPET
  end
end
