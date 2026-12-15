require "test_helper"

class RescriptRepresentationTrailingTest < RosettaTest
  track "rescript"

  def test_ignores_trailing_commas_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = add(left, right)
    SOLUTION
      let total = add(left, right,)
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      let items = [1, 2]
    SOLUTION
      let items = [1, 2,]
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      let one = 1
      let two = 2
    SOLUTION
      let one = 1;
      let two = 2;
    SAME
  end
end
