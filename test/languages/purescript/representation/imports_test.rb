require "test_helper"

class PureScriptRepresentationImportsTest < RosettaTest
  track "purescript"

  def test_drops_imports_with_hiding
    assert_same_representation <<~SOLUTION, <<~SAME
      import Data.Array hiding (filter)

      evens items = filter even items
    SOLUTION
      evens items = filter even items
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import Prelude
      import Data.Array (filter)
      import Data.Map as Map

      evens items = filter even items
    SOLUTION
      evens items = filter even items
    SAME
  end
end
