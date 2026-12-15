require "test_helper"

class JRepresentationRulesTest < RosettaTest
  track "j"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      leap =: (0 = 4&|
    SOLUTION
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      mean =: +/ % #
    SOLUTION
      mean=:+/%#
    SAME
  end

  def test_keeps_fcase_apart_from_case
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pick =: {{ select. y case. 1 do. 2 fcase. 1 do. 2 end. }}
    SOLUTION
      pick =: {{ select. y case. 1 do. 2 end. }}
    DIFFERENT
  end

  def test_keeps_for_apart_from_for_with_a_name
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: {{ for. y do. y end. }}
    SOLUTION
      total =: {{ for_item. y do. y end. }}
    DIFFERENT
  end

  def test_keeps_global_assignment_apart_from_local_at_top_level
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: 1
    SOLUTION
      total =. 1
    DIFFERENT
  end

  def test_keeps_global_assignments_apart_from_local
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: {{ count =: y }}
    SOLUTION
      total =: {{ count =. y }}
    DIFFERENT
  end

  def test_keeps_primitives_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: +/
    SOLUTION
      total =: */
    DIFFERENT
  end

  def test_keeps_the_condition_apart_from_the_body
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      check =: {{ if. y do. end. }}
    SOLUTION
      check =: {{ if. do. y end. }}
    DIFFERENT
  end

  def test_keeps_the_order_of_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      difference =: x - y
    SOLUTION
      difference =: y - x
    DIFFERENT
  end

  def test_keeps_while_apart_from_whilst
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      check =: {{ while. y do. y end. }}
    SOLUTION
      check =: {{ whilst. y do. y end. }}
    DIFFERENT
  end
end
