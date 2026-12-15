require "test_helper"

class PureScriptSnippetRulesTest < RosettaTest
  track "purescript"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double :: Int -> Int
      double count = count * 2



      triple :: Int -> Int
      triple count = count * 3
    SOLUTION
      double :: Int -> Int
      double count = count * 2

      triple :: Int -> Int
      triple count = count * 3
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      greeting :: String
      greeting = "-- hello {- world -}"
    SOLUTION
      greeting :: String
      greeting = "-- hello {- world -}"
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      limit :: Int
      limit = 10

      import Data.Array (filter)

      small :: Array Int -> Array Int
      small = filter (_ < limit)
    SOLUTION
      limit :: Int
      limit = 10

      import Data.Array (filter)

      small :: Array Int -> Array Int
      small = filter (_ < limit)
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      {- Adds two numbers -}
      add :: Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add :: Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add :: Int -> Int -> Int
      add left right = left + right -- the sum
    SOLUTION
      add :: Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Adds two numbers
      add :: Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add :: Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- | Adds two numbers
      add :: Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add :: Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_skips_imports_over_several_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Data.Array
        ( filter
        , length
        )

      evens :: Array Int -> Array Int
      evens = filter even
    SOLUTION
      evens :: Array Int -> Array Int
      evens = filter even
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Prelude
      import Data.Array (filter)
      import Data.Map as Map

      evens :: Array Int -> Array Int
      evens = filter even
    SOLUTION
      evens :: Array Int -> Array Int
      evens = filter even
    SNIPPET
  end

  def test_skips_module_header_with_blank_lines_inside
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Zipper (
          zipper,

          fromTree
      ) where

      import Data.List
        (sort)

      zipper = 1
    SOLUTION
      zipper = 1
    SNIPPET
  end

  def test_skips_module_header_with_exports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Maths
        ( add
        , double
        ) where

      add :: Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add :: Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Maths where

      add :: Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add :: Int -> Int -> Int
      add left right = left + right
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      double :: Int -> Int
      double count = count * 2


    SOLUTION
      double :: Int -> Int
      double count = count * 2
    SNIPPET
  end

  def test_counting_with_docs_imports_and_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- | Counting things.
      module Counting
        ( count
        , double
        ) where

      import Prelude
      import Data.Array (length)
      import Data.Map as Map

      {- Counts the items -}
      count :: Array Int -> Int
      count items = length items -- how many



      -- | Doubles a number.
      double :: Int -> Int
      double n = n * 2
    SOLUTION
      count :: Array Int -> Int
      count items = length items

      double :: Int -> Int
      double n = n * 2
    SNIPPET
  end

  def test_greeter_with_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Greeter where

      import Prelude

      -- Says hello
      greet :: String -> String
      greet name = "Hello, " <> name <> "!" -- friendly

      shout :: String -> String
      shout name = "-- " <> name {- loud -}
        where
        ignored = "{- not a comment -}"
    SOLUTION
      greet :: String -> String
      greet name = "Hello, " <> name <> "!"

      shout :: String -> String
      shout name = "-- " <> name
        where
        ignored = "{- not a comment -}"
    SNIPPET
  end

  def test_shapes_with_leading_blank_lines_and_multiline_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET


      module Shapes where

      import Data.Maybe (Maybe(..))
      import Data.Array
        ( head
        , tail
        )

      -- | A shape.
      data Shape = Circle Int | Square Int

      {- The area -}
      area :: Shape -> Int
      area (Circle r) = 3 * r * r
      area (Square s) = s * s
    SOLUTION
      data Shape = Circle Int | Square Int

      area :: Shape -> Int
      area (Circle r) = 3 * r * r
      area (Square s) = s * s
    SNIPPET
  end
end
