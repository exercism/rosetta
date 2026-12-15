require "test_helper"

class HaskellSnippetRulesTest < RosettaTest
  track "haskell"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      dashes = "-- not a comment"
    SOLUTION
      dashes = "-- not a comment"
    SNIPPET
  end

  def test_keeps_pragmas_below_the_first_declaration
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double n = n * 2
      {-# INLINE double #-}
    SOLUTION
      double n = n * 2
      {-# INLINE double #-}
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      {- Doubles a number -}
      double n = n * 2 {- twice -}
    SOLUTION
      double n = n * 2
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Doubles a number
      double n = n * 2 -- twice
    SOLUTION
      double n = n * 2
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- | Doubles a number
      double :: Int -> Int
      double n = n * 2
    SOLUTION
      double :: Int -> Int
      double n = n * 2
    SNIPPET
  end

  def test_skips_everything_above_the_first_declaration
    assert_snippet <<~SOLUTION, <<~SNIPPET
      {-# LANGUAGE TupleSections #-}
      module Maths (double) where

      import Data.List (sort)

      double :: Int -> Int
      double n = n * 2
    SOLUTION
      double :: Int -> Int
      double n = n * 2
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Data.List (sort)
      import qualified Data.Map as Map

      double n = n * 2
    SOLUTION
      double n = n * 2
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Maths (double) where

      double n = n * 2
    SOLUTION
      double n = n * 2
    SNIPPET
  end

  def test_skips_pragmas
    assert_snippet <<~SOLUTION, <<~SNIPPET
      {-# LANGUAGE TupleSections #-}

      pair n = (n, )
    SOLUTION
      pair n = (n, )
    SNIPPET
  end

  def test_letters_with_pragmas_imports_and_comments
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      {-# LANGUAGE TupleSections #-}
      {-# LANGUAGE LambdaCase #-}

      -- | Counting letters.
      module Letters (count, pairUp) where

      -- Library helpers
      import qualified Data.Map as Map
      import Data.List (sort)

      {- Counts how often each letter appears -}
      count :: String -> Map.Map Char Int
      count text = Map.fromListWith (+) (map (, 1) text) -- one per letter

      {-| Pairs each letter with a dash. -}
      pairUp :: String -> [(Char, String)]
      pairUp = map (\c -> (c, "-- dash"))
    SOLUTION
      count :: String -> Map.Map Char Int
      count text = Map.fromListWith (+) (map (, 1) text)

      pairUp :: String -> [(Char, String)]
      pairUp = map (\c -> (c, "-- dash"))
    SNIPPET
  end

  def test_bob_with_guards_and_trailing_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Bob (responseFor) where

      import Data.Char (isSpace, isUpper)
      import Data.List (dropWhileEnd)

      -- | Bob answers like a teenager.
      responseFor :: String -> String
      responseFor input
        | isSilence = "Fine. Be that way!"  -- nothing said
        | otherwise = "Whatever."
        where
          isSilence = all isSpace input {- blank -}


      -- Not used yet
      shout :: String -> Bool
      shout = all isUpper
    SOLUTION
      responseFor :: String -> String
      responseFor input
        | isSilence = "Fine. Be that way!"
        | otherwise = "Whatever."
        where
          isSilence = all isSpace input

      shout :: String -> Bool
      shout = all isUpper
    SNIPPET
  end

  def test_counter_with_a_pragma_after_a_declaration
    assert_snippet <<~SOLUTION, <<~SNIPPET
      {-# LANGUAGE ScopedTypeVariables #-}
      module Counter
        ( Counter
        , next
        ) where

      import Data.IORef

      {- A counter that only goes up -}
      newtype Counter = Counter Int


      -- | The next number.
      next :: Counter -> Counter
      next (Counter n) = Counter (n + 1) -- add one

      {-# INLINE next #-}

      start :: Counter
      start = Counter 0
    SOLUTION
      newtype Counter = Counter Int

      next :: Counter -> Counter
      next (Counter n) = Counter (n + 1)

      {-# INLINE next #-}

      start :: Counter
      start = Counter 0
    SNIPPET
  end
end
