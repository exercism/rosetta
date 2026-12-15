require "test_helper"

class EuphoriaRepresentationNamesTest < RosettaTest
  track "euphoria"

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        function double(integer number)
            return number * 2
        end function
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[integer]
    )
  end

  def test_renames_procedures
    assert_names(
      <<~SOLUTION,
        procedure greet()
        end procedure
      SOLUTION
      placeholders: %w[greet],
      unchanged: []
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        type positive(integer number)
            return number > 0
        end type
      SOLUTION
      placeholders: %w[positive number],
      unchanged: %w[integer]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        integer total = 0
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[integer]
    )
  end

  def test_renames_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        function double(integer number = 1)
            return number * 2
        end function
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[integer]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        constant LIMIT = 10
      SOLUTION
      placeholders: %w[LIMIT],
      unchanged: []
    )
  end

  def test_renames_enum_members
    assert_names(
      <<~SOLUTION,
        enum RED, GREEN
      SOLUTION
      placeholders: %w[RED GREEN],
      unchanged: []
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for i = 1 to 3 do
            print(1, i)
        end for
      SOLUTION
      placeholders: %w[i],
      unchanged: %w[print]
    )
  end

  def test_renames_namespaces
    assert_names(
      <<~SOLUTION,
        namespace scrabble_score
      SOLUTION
      placeholders: %w[scrabble_score],
      unchanged: []
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        function shout(sequence text)
            return upper(text)
        end function
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[upper]
    )
  end

  def test_keeps_names_with_a_namespace_the_solution_did_not_define
    assert_names(
      <<~SOLUTION,
        include std/math.e as math

        integer total = math:sum({1, 2})
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[sum]
    )
  end
end
