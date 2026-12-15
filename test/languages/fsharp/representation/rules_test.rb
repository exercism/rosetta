require "test_helper"

class FSharpRepresentationRulesTest < RosettaTest
  track "fsharp"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      let size = = =
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers
      let add left right =
          left + right (* The sum *)

      /// Says hello
      let hello = "Hello"
    SOLUTION
      let add left right =
          left + right

      let hello = "Hello"
    SAME
  end

  def test_drops_opens
    assert_same_representation <<~SOLUTION, <<~SAME
      open System
      open System.Collections.Generic

      let count = 1
    SOLUTION
      let count = 1
    SAME
  end

  def test_ignores_elif_and_else_if
    assert_same_representation <<~SOLUTION, <<~SAME
      let sign count =
          if count > 0 then 1 elif count < 0 then -1 else 0
    SOLUTION
      let sign count =
          if count > 0 then 1 else if count < 0 then -1 else 0
    SAME
  end

  def test_ignores_in_after_let
    assert_same_representation <<~SOLUTION, <<~SAME
      let total count =
          let doubled = count * 2 in doubled
    SOLUTION
      let total count =
          let doubled = count * 2
          doubled
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      let   add   ( count  :     int) =
          count   +  1
    SOLUTION
      let add (count: int) =
          count + 1
    SAME
  end

  def test_ignores_line_breaks_in_if
    assert_same_representation <<~SOLUTION, <<~SAME
      let pick count other =
          if count > 0 then
              count
          else
              other
    SOLUTION
      let pick count other = if count > 0 then count else other
    SAME
  end

  def test_ignores_list_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      let items = [1; 2; 3]
    SOLUTION
      let items = [
          1
          2
          3 ]
    SAME
  end

  def test_ignores_trailing_semicolons_in_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      let items = [1; 2; 3;]
    SOLUTION
      let items = [1; 2; 3]
    SAME
  end

  def test_keeps_none_apart_from_a_variable
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let size shape =
          match shape with
          | Some count -> count
          | None -> 0
    SOLUTION
      let size shape =
          match shape with
          | Some count -> count
          | count -> 0
    DIFFERENT
  end

  def test_keeps_the_order_of_list_items
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let items = [1; 2]
    SOLUTION
      let items = [2; 1]
    DIFFERENT
  end

  def test_keeps_the_return_type_of_a_function
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let add (left: int) (right: int): int = left + right
    SOLUTION
      let add (left: int) (right: int) = left + right
    DIFFERENT
  end
end
