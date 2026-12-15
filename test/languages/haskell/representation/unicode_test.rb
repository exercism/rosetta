require "test_helper"

class HaskellRepresentationUnicodeTest < RosettaTest
  track "haskell"

  def test_ignores_unicode_bind_arrows
    assert_same_representation <<~SOLUTION, <<~SAME
      main = do
        line <- getLine
        putStrLn line
    SOLUTION
      main = do
        line ← getLine
        putStrLn line
    SAME
  end

  def test_ignores_unicode_constraint_arrows
    assert_same_representation <<~SOLUTION, <<~SAME
      total :: Num a => [a] -> a
      total xs = sum xs
    SOLUTION
      total :: Num a ⇒ [a] -> a
      total xs = sum xs
    SAME
  end

  def test_ignores_unicode_forall
    assert_same_representation <<~SOLUTION, <<~SAME
      {-# LANGUAGE RankNTypes #-}

      same :: forall a. a -> a
      same value = value
    SOLUTION
      {-# LANGUAGE RankNTypes #-}

      same :: ∀ a. a -> a
      same value = value
    SAME
  end

  def test_ignores_unicode_function_arrows
    assert_same_representation <<~SOLUTION, <<~SAME
      double :: Int -> Int
      double n = n * 2
    SOLUTION
      double :: Int → Int
      double n = n * 2
    SAME
  end

  def test_ignores_unicode_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      double :: Int -> Int
      double n = n * 2
    SOLUTION
      double ∷ Int -> Int
      double n = n * 2
    SAME
  end
end
