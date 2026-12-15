require "test_helper"

class HaskellRepresentationBracesTest < RosettaTest
  track "haskell"

  def test_ignores_braces_and_semicolons_in_case
    assert_same_representation <<~SOLUTION, <<~SAME
      sign n = case n of
        0 -> 0
        _ -> 1
    SOLUTION
      sign n = case n of { 0 -> 0; _ -> 1 }
    SAME
  end

  def test_ignores_braces_and_semicolons_in_do
    assert_same_representation <<~SOLUTION, <<~SAME
      greet name = do
        putStrLn "Hello"
        putStrLn name
    SOLUTION
      greet name = do { putStrLn "Hello"; putStrLn name }
    SAME
  end

  def test_ignores_line_breaks_before_guards
    assert_same_representation <<~SOLUTION, <<~SAME
      sign n
        | n > 0 = 1
        | otherwise = 0
    SOLUTION
      sign n | n > 0 = 1 | otherwise = 0
    SAME
  end
end
