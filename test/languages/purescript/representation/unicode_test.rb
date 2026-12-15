require "test_helper"

class PureScriptRepresentationUnicodeTest < RosettaTest
  track "purescript"

  def test_ignores_unicode_arrows
    assert_same_representation <<~SOLUTION, <<~SAME
      same :: Int → Int
      same count = count
    SOLUTION
      same :: Int -> Int
      same count = count
    SAME
  end

  def test_ignores_unicode_binding_arrows
    assert_same_representation <<~SOLUTION, <<~SAME
      main = do
        line ← getLine
        log line
    SOLUTION
      main = do
        line <- getLine
        log line
    SAME
  end

  def test_ignores_unicode_double_colons
    assert_same_representation <<~SOLUTION, <<~SAME
      same ∷ Int -> Int
      same count = count
    SOLUTION
      same :: Int -> Int
      same count = count
    SAME
  end

  def test_ignores_unicode_fat_arrows
    assert_same_representation <<~SOLUTION, <<~SAME
      same :: forall element. Eq element ⇒ element -> element
      same item = item
    SOLUTION
      same :: forall element. Eq element => element -> element
      same item = item
    SAME
  end

  def test_ignores_unicode_forall
    assert_same_representation <<~SOLUTION, <<~SAME
      same :: ∀ element. element -> element
      same item = item
    SOLUTION
      same :: forall element. element -> element
      same item = item
    SAME
  end

  def test_ignores_unicode_lambda_arrows
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      double = \count → count * 2
    SOLUTION
      double = \count -> count * 2
    SAME
  end
end
