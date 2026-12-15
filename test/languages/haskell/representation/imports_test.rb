require "test_helper"

class HaskellRepresentationImportsTest < RosettaTest
  track "haskell"

  def test_drops_bare_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import Data.Char

      total xs = sum xs
    SOLUTION
      total xs = sum xs
    SAME
  end

  def test_drops_hiding_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import Prelude hiding (lookup)

      total xs = sum xs
    SOLUTION
      total xs = sum xs
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import Data.List (sort)

      total xs = sum (sort xs)
    SOLUTION
      total xs = sum (sort xs)
    SAME
  end

  def test_drops_qualified_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import qualified Data.Map as Map

      count m = Map.size m
    SOLUTION
      count m = Map.size m
    SAME
  end
end
