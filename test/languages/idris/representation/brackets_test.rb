require "test_helper"

class IdrisRepresentationBracketsTest < RosettaTest
  track "idris"

  def test_ignores_brackets_around_conditions
    assert_same_representation <<~SOLUTION, <<~SAME
      sign : Int -> Int
      sign count = if (count == 0) then 0 else 1
    SOLUTION
      sign : Int -> Int
      sign count = if count == 0 then 0 else 1
    SAME
  end

  def test_ignores_brackets_around_function_bodies
    assert_same_representation <<~SOLUTION, <<~SAME
      score : Int -> Int
      score count = (double count)
    SOLUTION
      score : Int -> Int
      score count = double count
    SAME
  end

  def test_ignores_brackets_around_list_items
    assert_same_representation <<~SOLUTION, <<~SAME
      pair : List Int
      pair = [(double 1), 2]
    SOLUTION
      pair : List Int
      pair = [double 1, 2]
    SAME
  end

  def test_ignores_brackets_around_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      score : Int -> Int
      score (count) = count
    SOLUTION
      score : Int -> Int
      score count = count
    SAME
  end

  def test_ignores_brackets_around_patterns_in_case_branches
    assert_same_representation <<~SOLUTION, <<~SAME
      first : Maybe Int -> Int
      first items = case items of
        (Just value) => value
        _ => 0
    SOLUTION
      first : Maybe Int -> Int
      first items = case items of
        Just value => value
        _ => 0
    SAME
  end

  def test_ignores_brackets_around_types
    assert_same_representation <<~SOLUTION, <<~SAME
      first : (List Int) -> Int
    SOLUTION
      first : List Int -> Int
    SAME
  end

  def test_keeps_brackets_around_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      score : Int -> Int
      score count = double (triple count)
    SOLUTION
      score : Int -> Int
      score count = double triple count
    DIFFERENT
  end

  def test_keeps_brackets_around_implementation_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Show (Tree item) where
        show _ = ""
    SOLUTION
      Show Tree item where
        show _ = ""
    DIFFERENT
  end

  def test_keeps_brackets_around_operands_at_the_end_of_a_file
    refute_same_representation <<~SOLUTION.chomp, <<~DIFFERENT.chomp
      score : Int -> Int
      score count = (double count) - (triple count)
    SOLUTION
      score : Int -> Int
      score count = double count - triple count
    DIFFERENT
  end

  def test_keeps_brackets_around_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      score : Int -> Int
      score count = (double count) + 1
    SOLUTION
      score : Int -> Int
      score count = double count + 1
    DIFFERENT
  end

  def test_keeps_brackets_around_patterns_of_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      first : Maybe Int -> Int
      first (Just value) = value
    SOLUTION
      first : Maybe Int -> Int
      first Just value = value
    DIFFERENT
  end

  def test_keeps_operators_in_brackets
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      joined : List Int -> List Int
      joined = foldr (++) []
    SOLUTION
      joined : List Int -> List Int
      joined = foldr ++ []
    DIFFERENT
  end
end
