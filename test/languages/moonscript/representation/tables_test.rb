require "test_helper"

class MoonscriptRepresentationTablesTest < RosettaTest
  track "moonscript"

  def test_ignores_braces_on_tables_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      move point, row: 1
    SOLUTION
      move point, {row: 1}
    SAME
  end

  def test_ignores_braces_on_tables_over_several_lines
    assert_same_representation <<~SOLUTION, <<~SAME
      point =
        row: 1
        column: 2
    SOLUTION
      point = {row: 1, column: 2}
    SAME
  end

  def test_ignores_braces_on_tables
    assert_same_representation <<~SOLUTION, <<~SAME
      point = row: 1, column: 2
    SOLUTION
      point = {row: 1, column: 2}
    SAME
  end

  def test_ignores_functions_in_tables
    assert_same_representation <<~SOLUTION, <<~SAME
      tools = {
        double: (count) ->
          count * 2
      }
    SOLUTION
      tools =
        double: (count) ->
          count * 2
    SAME
  end

  def test_ignores_separators_in_tables
    assert_same_representation <<~SOLUTION, <<~SAME
      items = {1, 2,}
    SOLUTION
      items = {
        1
        2
      }
    SAME
  end

  def test_ignores_shorthand_keys
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 1
      point = {:count}
    SOLUTION
      count = 1
      point = {count: count}
    SAME
  end

  def test_keeps_computed_keys_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      point = {[row]: 1}
    SOLUTION
      point = {row: 1}
    DIFFERENT
  end

  def test_keeps_tables_in_calls_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      move row: 1, column: 2
    SOLUTION
      move {row: 1}, {column: 2}
    DIFFERENT
  end
end
