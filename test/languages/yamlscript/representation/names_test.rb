require "test_helper"

class YAMLScriptRepresentationNamesTest < RosettaTest
  track "yamlscript"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      limit =: 10
      defn add(left right): left + right + limit
    SOLUTION
      most =: 10
      defn sum(a b): a + b + most
    SAME
  end

  def test_keeps_names_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      defn greet(name): "Hello $name"
    SOLUTION
      defn greet(friend): "Hello $friend"
    DIFFERENT
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        defn change(items):
          str/join: items.map(inc)
      SOLUTION
      placeholders: %w[change items],
      unchanged: %w[str/join inc]
    )
  end

  def test_renames_anonymous_function_parameters
    assert_names(
      <<~SOLUTION,
        map _ numbers:
          fn(number): number + 1
        =>: (fn [price] price)
      SOLUTION
      placeholders: %w[number price],
      unchanged: %w[map]
    )
  end

  def test_renames_functions_parameters_and_variables
    assert_names(
      <<~SOLUTION,
        limit =: 10
        defn add(left right):
          total =: left + right
          min: total limit
        add: 1 2
      SOLUTION
      placeholders: %w[limit add left right total],
      unchanged: %w[min]
    )
  end

  def test_renames_names_in_bindings
    assert_names(
      <<~SOLUTION,
        loop index 0:
          recur: index.++
        each price prices:
          say: price
        =>: (let [size 1] size)
      SOLUTION
      placeholders: %w[index price size],
      unchanged: %w[recur say]
    )
  end

  def test_renames_names_taken_from_a_vector
    assert_names(
      <<~SOLUTION,
        defn area(size):
          [width height] =: size
          =>: width * height
      SOLUTION
      placeholders: %w[area size width height],
      unchanged: %w[]
    )
  end

  def test_renames_rest_parameters
    assert_names(
      <<~SOLUTION,
        defn total(start *prices):
          apply: add start prices
      SOLUTION
      placeholders: %w[total start prices],
      unchanged: %w[apply]
    )
  end

  def test_renames_vector_names_in_bindings
    assert_names(
      <<~SOLUTION,
        loop [start *others] numbers:
          recur: others
      SOLUTION
      placeholders: %w[start others],
      unchanged: %w[recur]
    )
  end
end
