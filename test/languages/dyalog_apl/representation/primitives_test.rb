require "test_helper"

class DyalogAplRepresentationPrimitivesTest < RosettaTest
  track "dyalog-apl"

  def test_ignores_spaces_in_indices
    assert_same_representation <<~SOLUTION, <<~SAME
      Item←{items[1; 2]}
    SOLUTION
      Item←{items[1;2]}
    SAME
  end

  def test_ignores_the_two_ways_to_write_and
    assert_same_representation <<~SOLUTION, <<~SAME
      both←left^right
    SOLUTION
      both←left∧right
    SAME
  end

  def test_ignores_the_two_ways_to_write_residue
    assert_same_representation <<~SOLUTION, <<~SAME
      rest←2∣items
    SOLUTION
      rest←2|items
    SAME
  end

  def test_keeps_a_left_argument_braces_apart
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
 result←left Total items
 result←items
    SOLUTION
 result←{left}Total items
 result←items
    DIFFERENT
  end

  def test_keeps_and_apart_from_or
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      both←left∧right
    SOLUTION
      both←left∨right
    DIFFERENT
  end

  def test_keeps_braces_around_the_result_apart
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
 result←Total items
 result←items
    SOLUTION
 {result}←Total items
 result←items
    DIFFERENT
  end

  def test_keeps_index_semicolons
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Item←{items[1;2]}
    SOLUTION
      Item←{items[1 2]}
    DIFFERENT
  end

  def test_keeps_indices_apart_by_position
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Item←{items[1;]}
    SOLUTION
      Item←{items[;1]}
    DIFFERENT
  end

  def test_keeps_left_operands_apart_from_right_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Apply←{⍺⍺ ⍵}
    SOLUTION
      Apply←{⍵⍵ ⍵}
    DIFFERENT
  end

  def test_keeps_maximum_apart_from_minimum
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Top←{⌈/⍵}
    SOLUTION
      Top←{⌊/⍵}
    DIFFERENT
  end

  def test_keeps_output_apart_from_input
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Show←{⎕←⍵}
    SOLUTION
      Show←{⍞←⍵}
    DIFFERENT
  end

  def test_keeps_primitives_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Total←{+/⍵}
    SOLUTION
      Total←{×/⍵}
    DIFFERENT
  end

  def test_keeps_recursion_apart_from_other_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Count←{⍵=0:0 ⋄ ∇ ⍵-1}
    SOLUTION
      Count←{⍵=0:0 ⋄ ⍵-1}
    DIFFERENT
  end

  def test_keeps_system_functions_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Total←{⎕UCS ⍵}
    SOLUTION
      Total←{⎕C ⍵}
    DIFFERENT
  end

  def test_keeps_system_names_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ⎕IO←0
    SOLUTION
      ⎕ML←0
    DIFFERENT
  end

  def test_ignores_case_of_system_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      Code←{⎕ucs ⍵}
    SOLUTION
      Code←{⎕UCS ⍵}
    SAME
  end
end
