require "test_helper"

class NimRepresentationParametersTest < RosettaTest
  track "nim"

  def test_gives_each_parameter_its_own_default
    assert_same_representation <<~SOLUTION, <<~SAME
      proc add(left, right = 1): int = left + right
    SOLUTION
      proc add(left = 1, right = 1): int = left + right
    SAME
  end

  def test_gives_each_parameter_its_own_type
    assert_same_representation <<~SOLUTION, <<~SAME
      proc add(left, right: int): int = left + right
    SOLUTION
      proc add(left: int, right: int): int = left + right
    SAME
  end

  def test_keeps_parameter_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      proc show(left, right: int): int = left
    SOLUTION
      proc show(left: int, right: string): int = left
    DIFFERENT
  end

  def test_keeps_parameters_apart_from_none
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      proc greet(name: string) = discard
    SOLUTION
      proc greet() = discard
    DIFFERENT
  end
end
