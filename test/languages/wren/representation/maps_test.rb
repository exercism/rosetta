require "test_helper"

class WrenRepresentationMapsTest < RosettaTest
  track "wren"

  def test_sorts_maps_without_looking_at_names
    assert_same_representation <<~SOLUTION, <<~SAME
      var first = "a"
      var second = "b"
      var scores = {first: 1, second: 2}
    SOLUTION
      var zeta = "a"
      var alpha = "b"
      var scores = {zeta: 1, alpha: 2}
    SAME
  end

  def test_sorts_maps
    assert_same_representation <<~SOLUTION, <<~SAME
      var scores = {"b": 1, "a": 2}
    SOLUTION
      var scores = {"a": 2, "b": 1}
    SAME
  end

  def test_sorts_maps_with_number_keys
    assert_same_representation <<~SOLUTION, <<~SAME
      var scores = {2: 1, 1: 2}
    SOLUTION
      var scores = {1: 2, 2: 1}
    SAME
  end

  def test_keeps_map_values_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var scores = {"a": 1}
    SOLUTION
      var scores = {"a": 2}
    DIFFERENT
  end
end
