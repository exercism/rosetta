require "test_helper"

class NimRepresentationRulesTest < RosettaTest
  track "nim"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      proc add( =
    SOLUTION
  end

  def test_ignores_brackets_around_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      echo(1, 2)
    SOLUTION
      echo 1, 2
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = (price * count) + tax
    SOLUTION
      let total = price * count + tax
    SAME
  end

  def test_ignores_empty_brackets_after_a_generic_routine
    assert_same_representation <<~SOLUTION, <<~SAME
      iterator items[T] = discard
    SOLUTION
      iterator items[T]() = discard
    SAME
  end

  def test_ignores_empty_brackets_after_a_routine
    assert_same_representation <<~SOLUTION, <<~SAME
      proc greet = discard
    SOLUTION
      proc greet() = discard
    SAME
  end

  def test_ignores_names
    solution = <<~SOLUTION
      proc add(left, right: int): int = left + right
    SOLUTION
    assert_same_representation solution, <<~SAME
      proc plus(first, second: int): int = first + second
    SAME
    refute_same_representation solution, <<~DIFFERENT
      proc add(left, right: int): int = left + left
    DIFFERENT
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      let items = @[1, 2,]
    SOLUTION
      let items = @[1, 2]
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      let count = 1;
    SOLUTION
      let count = 1
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let total = (price + tax) * count
    SOLUTION
      let total = price + tax * count
    DIFFERENT
  end

  def test_keeps_doubled_braces_as_text
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let braces = fmt"{{count}}"
    SOLUTION
      let braces = fmt"{count}"
    DIFFERENT
  end

  def test_keeps_exported_names_apart_from_private_ones
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      proc add*(left, right: int): int = left + right
    SOLUTION
      proc add(left, right: int): int = left + right
    DIFFERENT
  end

  def test_keeps_let_apart_from_var
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let count = 1
    SOLUTION
      var count = 1
    DIFFERENT
  end

  def test_keeps_procs_apart_from_funcs
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      proc add(left, right: int): int = left + right
    SOLUTION
      func add(left, right: int): int = left + right
    DIFFERENT
  end

  def test_keeps_result
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      proc one(): int = result
    SOLUTION
      proc one(): int = 1
    DIFFERENT
  end
end
