require "test_helper"

class CoffeescriptRepresentationWordsTest < RosettaTest
  track "coffeescript"

  def test_ignores_and
    assert_same_representation <<~SOLUTION, <<~SAME
      both = left and right
    SOLUTION
      both = left && right
    SAME
  end

  def test_ignores_is
    assert_same_representation <<~SOLUTION, <<~SAME
      equal = left is right
    SOLUTION
      equal = left == right
    SAME
  end

  def test_ignores_isnt
    assert_same_representation <<~SOLUTION, <<~SAME
      other = left isnt right
    SOLUTION
      other = left != right
    SAME
  end

  def test_ignores_no_and_off
    assert_same_representation <<~SOLUTION, <<~SAME
      flags = [no, off]
    SOLUTION
      flags = [false, false]
    SAME
  end

  def test_ignores_not
    assert_same_representation <<~SOLUTION, <<~SAME
      other = not ready
    SOLUTION
      other = !ready
    SAME
  end

  def test_ignores_or
    assert_same_representation <<~SOLUTION, <<~SAME
      either = left or right
    SOLUTION
      either = left || right
    SAME
  end

  def test_ignores_yes_and_on
    assert_same_representation <<~SOLUTION, <<~SAME
      flags = [yes, on]
    SOLUTION
      flags = [true, true]
    SAME
  end

  def test_keeps_true_apart_from_false
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ready = true
    SOLUTION
      ready = false
    DIFFERENT
  end
end
