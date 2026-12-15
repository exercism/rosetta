require "test_helper"

class SMLRepresentationRulesTest < RosettaTest
  track "sml"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      val count = (
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      (* Adds one *)
      fun increment count = count + 1
    SOLUTION
      fun increment count = count + 1
    SAME
  end

  def test_drops_line_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      (*) Adds one
      fun increment count = count + 1
    SOLUTION
      fun increment count = count + 1
    SAME
  end

  def test_drops_opens
    assert_same_representation <<~SOLUTION, <<~SAME
      open List

      val backwards = rev
    SOLUTION
      val backwards = rev
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      fun add (left, right) =
        left + right
    SOLUTION
      fun   add (left,right) = left+right
    SAME
  end

  def test_ignores_the_bar_before_the_first_case
    assert_same_representation <<~SOLUTION, <<~SAME
      fun sign count = case count of | 0 => 1 | _ => 2
    SOLUTION
      fun sign count = case count of 0 => 1 | _ => 2
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      val count = 1;
      val total = 2;
    SOLUTION
      val count = 1
      val total = 2
    SAME
  end

  def test_keeps_cases_in_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fun sign count = case count of 0 => 1 | _ => 2
    SOLUTION
      fun sign count = case count of _ => 2 | 0 => 1
    DIFFERENT
  end

  def test_keeps_comparisons_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fun same count = count = 1
    SOLUTION
      fun same count = count <> 1
    DIFFERENT
  end

  def test_keeps_exception_copies_apart_from_values
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      exception Oops = Fail
    SOLUTION
      exception Oops of Fail
    DIFFERENT
  end

  def test_keeps_opaque_signatures_apart_from_transparent
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      structure Counter :> COUNTER = struct end
    SOLUTION
      structure Counter : COUNTER = struct end
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fun next count = count + 1
    SOLUTION
      fun next count = count - 1
    DIFFERENT
  end

  def test_keeps_rec_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val rec double = fn count => count * 2
    SOLUTION
      val double = fn count => count * 2
    DIFFERENT
  end

  def test_keeps_record_wildcards_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fun area {width, ...} = width
    SOLUTION
      fun area {width} = width
    DIFFERENT
  end

  def test_keeps_the_halves_of_local_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local val limit = 1 in val first = limit end
    SOLUTION
      local in val limit = 1 val first = limit end
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fun diff left right = left - right
    SOLUTION
      fun diff left right = right - left
    DIFFERENT
  end

  def test_keeps_typed_record_fields_apart_from_punned_fields
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fun area {width : int} = width
    SOLUTION
      fun area {width} = width
    DIFFERENT
  end

  def test_writes_punned_record_fields_in_full
    assert_same_representation <<~SOLUTION, <<~SAME
      fun area {width} = width
    SOLUTION
      fun area {width = width} = width
    SAME
  end
end
