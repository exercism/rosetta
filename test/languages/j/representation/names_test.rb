require "test_helper"

class JRepresentationNamesTest < RosettaTest
  track "j"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      distance =: {{
        different =. x ~: y
        +/ different
      }}
    SOLUTION
      hamming =: {{
        d =. x ~: y
        +/ d
      }}
    SAME
  end

  def test_ignores_spaces_around_names_in_a_string
    assert_same_representation <<~SOLUTION, <<~SAME
      'low high' =. y
    SOLUTION
      ' low   high ' =. y
    SAME
  end

  def test_keeps_arguments_and_operands
    assert_names(
      <<~SOLUTION,
        apply =: 2 : 0
          u v y + x + m + n
        )
      SOLUTION
      placeholders: %w[apply],
      unchanged: %w[u v y x m n]
    )
  end

  def test_keeps_arguments_in_a_string_on_the_left
    assert_names(
      <<~SOLUTION,
        adjust =: {{ 'low y' =. y }}
      SOLUTION
      placeholders: %w[adjust low],
      unchanged: %w[y]
    )
  end

  def test_keeps_arguments_that_are_assigned
    assert_names(
      <<~SOLUTION,
        adjust =: {{ y =. x + y }}
      SOLUTION
      placeholders: %w[adjust],
      unchanged: %w[x y]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        shout =: toupper@joinstring
      SOLUTION
      placeholders: %w[shout],
      unchanged: %w[toupper joinstring]
    )
  end

  def test_renames_assigned_variables
    assert_names(
      <<~SOLUTION,
        total =: 0
        double =: +:
      SOLUTION
      placeholders: %w[total double],
      unchanged: %w[0 +:]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        total =: {{
          label_again.
          y
          goto_again.
        }}
      SOLUTION
      placeholders: %w[total again],
      unchanged: %w[y]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        total =: {{
          for_item. y do.
            item * item_index
          end.
        }}
      SOLUTION
      placeholders: %w[total item],
      unchanged: %w[y]
    )
  end

  def test_renames_names_in_a_boxed_string_on_the_left
    assert_names(
      <<~SOLUTION,
        '`add sub' =: +`-
      SOLUTION
      placeholders: %w[add sub],
      unchanged: %w[+ -]
    )
  end

  def test_renames_names_in_a_string_on_the_left
    assert_names(
      <<~SOLUTION,
        'low high' =. y
        low + high
      SOLUTION
      placeholders: %w[low high],
      unchanged: %w[y +]
    )
  end

  def test_renames_names_inside_definitions
    assert_names(
      <<~SOLUTION,
        count =: {{
          total =. +/ y
          total * 2
        }}
      SOLUTION
      placeholders: %w[count total],
      unchanged: %w[y /]
    )
  end
end
