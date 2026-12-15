require "test_helper"

class JqRepresentationObjectsTest < RosettaTest
  track "jq"

  def test_ignores_a_quoted_object_key_given_on_its_own
    assert_same_representation <<~SOLUTION, <<~SAME
      {"name"}
    SOLUTION
      {name: .name}
    SAME
  end

  def test_ignores_a_variable_given_on_its_own_as_an_object_key
    assert_same_representation <<~SOLUTION, <<~SAME
      . as $name | {$name}
    SOLUTION
      . as $name | {name: $name}
    SAME
  end

  def test_ignores_a_variable_given_on_its_own_in_an_object_pattern
    assert_same_representation <<~SOLUTION, <<~SAME
      . as {$name} | $name
    SOLUTION
      . as {name: $name} | $name
    SAME
  end

  def test_ignores_an_object_key_given_on_its_own
    assert_same_representation <<~SOLUTION, <<~SAME
      {name}
    SOLUTION
      {name: .name}
    SAME
  end

  def test_keeps_computed_keys_apart_from_text_keys
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      {(.name): 1}
    SOLUTION
      {name: 1}
    DIFFERENT
  end

  def test_keeps_the_keys_of_objects
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      {name: 1}
    SOLUTION
      {title: 1}
    DIFFERENT
  end
end
