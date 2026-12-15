require "test_helper"

class IdrisRepresentationRulesTest < RosettaTest
  track "idris"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      score : Int
      score = (
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      ||| Adds two numbers
      add : Int -> Int -> Int
      -- the sum
      add left right = left + right {- done -}
    SOLUTION
      add : Int -> Int -> Int
      add left right = left + right
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import Data.List
      import public Data.Vect
      import Data.String as S

      evens : List Int -> List Int
      evens items = filter even items
    SOLUTION
      evens : List Int -> List Int
      evens items = filter even items
    SAME
  end

  def test_ignores_explicit_braces_and_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      sign : Nat -> Int
      sign count = case count of { Z => 0; _ => 1 }
    SOLUTION
      sign : Nat -> Int
      sign count = case count of
        Z => 0
        _ => 1
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      add : Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add : Int->Int->Int
      add left right =
        left+right
    SAME
  end

  def test_ignores_semicolons_in_lets
    assert_same_representation <<~SOLUTION, <<~SAME
      pair : Int
      pair = let left = 1; right = 2 in left
    SOLUTION
      pair : Int
      pair = let left = 1
                right = 2
            in left
    SAME
  end

  def test_ignores_the_implementation_keyword
    assert_same_representation <<~SOLUTION, <<~SAME
      implementation Show Shape where
        show _ = "shape"
    SOLUTION
      Show Shape where
        show _ = "shape"
    SAME
  end

  def test_ignores_the_space_in_lambda_case
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      first : Maybe Int -> Int
      first = \case
        Just value => value
        _ => 0
    SOLUTION
      first : Maybe Int -> Int
      first = \ case
        Just value => value
        _ => 0
    SAME
  end

  def test_ignores_unicode_binding_arrows
    assert_same_representation <<~SOLUTION, <<~SAME
      main : IO ()
      main = do
        line ← getLine
        putStrLn line
    SOLUTION
      main : IO ()
      main = do
        line <- getLine
        putStrLn line
    SAME
  end

  def test_keeps_constructor_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      data Shape = Circle Double | Square
    SOLUTION
      data Shape = Circle | Square Double
    DIFFERENT
  end

  def test_keeps_export_apart_from_public_export
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      export
      limit : Int
    SOLUTION
      public export
      limit : Int
    DIFFERENT
  end

  def test_keeps_fat_arrows_apart_from_arrows
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      same : Eq element => element -> Bool
    SOLUTION
      same : Eq element -> element -> Bool
    DIFFERENT
  end

  def test_keeps_list_items_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pair : List Int
      pair = [double 1, 2]
    SOLUTION
      pair : List Int
      pair = [double, 1 2]
    DIFFERENT
  end

  def test_keeps_tuples
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      first : (Int, Int) -> Int
      first (left, right) = left
    SOLUTION
      first : Int -> Int
      first left = left
    DIFFERENT
  end

  def test_keeps_walrus_apart_from_equals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      score : Int
      score = let count := 1 in count
    SOLUTION
      score : Int
      score = let count = 1 in count
    DIFFERENT
  end
end
