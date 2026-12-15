require "test_helper"

class ElmSnippetRulesTest < RosettaTest
  track "elm"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      next count =
          count + 1



      previous count =
          count - 1
    SOLUTION
      next count =
          count + 1

      previous count =
          count - 1
    SNIPPET
  end

  def test_keeps_block_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      note =
          "{- not a comment -}"
    SOLUTION
      note =
          "{- not a comment -}"
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      divider =
          "-- not a comment"
    SOLUTION
      divider =
          "-- not a comment"
    SNIPPET
  end

  def test_keeps_type_annotations
    assert_snippet <<~SOLUTION, <<~SNIPPET
      next : Int -> Int
      next count =
          count + 1
    SOLUTION
      next : Int -> Int
      next count =
          count + 1
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      next count =
          {- Adds one -}
          count + 1
    SOLUTION
      next count =
          count + 1
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      next count =
          count + 1 -- Adds one
    SOLUTION
      next count =
          count + 1
    SNIPPET
  end

  def test_removes_comments_inside_blocks
    assert_snippet <<~SOLUTION, <<~SNIPPET
      next count =
          let
              {- The new count -}
              total =
                  count + 1
          in
          total
    SOLUTION
      next count =
          let
              total =
                  count + 1
          in
          total
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Counter exposing (next)


      -- Adds one
      next : Int -> Int
      next count =
          count + 1
    SOLUTION
      next : Int -> Int
      next count =
          count + 1
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      {-| Adds one to the count.
      -}
      next : Int -> Int
      next count =
          count + 1
    SOLUTION
      next : Int -> Int
      next count =
          count + 1
    SNIPPET
  end

  def test_skips_imports_without_module_declaration
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import List

      next count =
          count + 1
    SOLUTION
      next count =
          count + 1
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Counter exposing (next)

      import List
      import Dict exposing (Dict)

      next count =
          count + 1
    SOLUTION
      next count =
          count + 1
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Counter exposing (next)

      next count =
          count + 1
    SOLUTION
      next count =
          count + 1
    SNIPPET
  end

  def test_skips_top_comments_and_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Counter exposing (next)

      -- Helpers
      import List

      next count =
          count + 1
    SOLUTION
      next count =
          count + 1
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      next count =
          count + 1


    SOLUTION
      next count =
          count + 1
    SNIPPET
  end

  def test_lasagna_with_docs_and_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Lasagna exposing (expectedMinutesInOven, remainingMinutesInOven)

      {-| Helpers for cooking a lasagna.
      -}

      import Basics exposing (Int)


      {-| How long a lasagna bakes.
      -}
      expectedMinutesInOven : Int
      expectedMinutesInOven =
          40



      {- Minutes left, given the time already spent -}


      remainingMinutesInOven : Int -> Int
      remainingMinutesInOven minutes =
          -- Take away the time already spent
          expectedMinutesInOven - minutes
    SOLUTION
      expectedMinutesInOven : Int
      expectedMinutesInOven =
          40

      remainingMinutesInOven : Int -> Int
      remainingMinutesInOven minutes =
          expectedMinutesInOven - minutes
    SNIPPET
  end

  def test_greeter_with_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Greeter exposing (greet)

      -- Text helpers
      import String

      {-| Greets someone. -}
      greet : String -> String
      greet name =
          -- Join the parts
          String.join " "
              [ "Hello, " -- not a comment: {- or --
              , name
              , "-- #1!" {- the ending -}
              ]


      shout : String -> String
      shout name =
          String.toUpper (greet name)
    SOLUTION
      greet : String -> String
      greet name =
          String.join " "
              [ "Hello, "
              , name
              , "-- #1!"
              ]

      shout : String -> String
      shout name =
          String.toUpper (greet name)
    SNIPPET
  end

  def test_counter_with_a_type_alias_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Counter exposing (Counter, next)

      import Dict exposing (Dict)
      import List


      {-| A counter. -}
      type alias Counter =
          { count : Int
          , seen : Dict Int Int
          }


      {- Moves on by one -}
      next : Counter -> Counter
      next counter =
          { counter
              | count = counter.count + 1 -- one more
              , seen = Dict.insert counter.count 1 counter.seen
          }
    SOLUTION
      type alias Counter =
          { count : Int
          , seen : Dict Int Int
          }

      next : Counter -> Counter
      next counter =
          { counter
              | count = counter.count + 1
              , seen = Dict.insert counter.count 1 counter.seen
          }
    SNIPPET
  end
end
