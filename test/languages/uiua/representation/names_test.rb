require "test_helper"

class UiuaRepresentationNamesTest < RosettaTest
  track "uiua"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      Double ← ×2
      Total ← Double /+
    SOLUTION
      Twice ← ×2
      Sum ← Twice /+
    SAME
  end

  def test_keeps_names_from_an_import
    assert_names(
      <<~SOLUTION,
        ~ "lib.ua" ~ Double
        Total ← Double 2
      SOLUTION
      placeholders: %w[Total],
      unchanged: %w[Double]
    )
  end

  def test_renames_bindings
    assert_names(
      <<~SOLUTION,
        Double ← ×2
        Total ← Double /+
      SOLUTION
      placeholders: %w[Double Total],
      unchanged: %w[× /]
    )
  end

  def test_renames_data_definitions_and_fields
    assert_names(
      <<~SOLUTION,
        ~ Point [X Y]
        Total ← Point 1 2
      SOLUTION
      placeholders: %w[Point X Y Total],
      unchanged: %w[1 2]
    )
  end

  def test_renames_names_in_modules
    assert_names(
      <<~SOLUTION,
        ┌─╴Clock
          Add ← +
        └─╴
        Total ← Clock~Add
      SOLUTION
      placeholders: %w[Clock Add Total],
      unchanged: %w[+]
    )
  end
end
