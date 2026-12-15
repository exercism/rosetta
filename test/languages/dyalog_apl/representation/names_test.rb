require "test_helper"

class DyalogAplRepresentationNamesTest < RosettaTest
  track "dyalog-apl"

  def test_ignores_brackets_around_one_name_on_the_left
    assert_same_representation <<~SOLUTION, <<~SAME
      (total)←1
    SOLUTION
      total←1
    SAME
  end

  def test_ignores_brackets_around_the_names_of_an_assignment
    assert_same_representation <<~SOLUTION, <<~SAME
      (first second)←1 2
    SOLUTION
      first second←1 2
    SAME
  end

  def test_ignores_case_of_system_names
    assert_same_representation <<~SOLUTION, <<~SAME
      ⎕io←0
    SOLUTION
      ⎕IO←0
    SAME
  end

  def test_ignores_double_brackets_around_the_names_of_an_assignment
    assert_same_representation <<~SOLUTION, <<~SAME
      ((first second))←1 2
    SOLUTION
      first second←1 2
    SAME
  end

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      Hamming←{
          different←⍺≠⍵
          +/different
      }
    SOLUTION
      Distance←{
          d←⍺≠⍵ ⋄ +/d
      }
    SAME
  end

  def test_ignores_spaces_in_the_header_locals
    assert_same_representation <<-'SOLUTION', <<-'SAME'
 result←Total items;first;second
 result←items
    SOLUTION
 result ← Total items ; first ; second
 result←items
    SAME
  end

  def test_keeps_argument_names
    assert_names(
      <<~SOLUTION,
        Total←{⍺←0 ⋄ ⍺+⍵}
      SOLUTION
      placeholders: %w[Total],
      unchanged: %w[⍺ ⍵]
    )
  end

  def test_keeps_names_from_another_namespace
    assert_names(
      <<~SOLUTION,
        Total←{#.Shop.Count ⍵}
      SOLUTION
      placeholders: %w[Total],
      unchanged: %w[Shop Count]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        Total←{count←Other ⍵ ⋄ count}
      SOLUTION
      placeholders: %w[Total count],
      unchanged: %w[Other]
    )
  end

  def test_keeps_operand_names
    assert_names(
      <<~SOLUTION,
        Twice←{⍺⍺ ⍺⍺ ⍵}
      SOLUTION
      placeholders: %w[Twice],
      unchanged: %w[⍺⍺ ⍵]
    )
  end

  def test_keeps_system_variables
    assert_names(
      <<~SOLUTION,
        Total←{⎕IO←0 ⋄ ⍵}
      SOLUTION
      placeholders: %w[Total],
      unchanged: %w[⎕IO ⍵]
    )
  end

  def test_renames_assigned_variables
    assert_names(
      <<~SOLUTION,
        Double←{2×⍵}
        Total←{
            sum←+/⍵
            Double sum
        }
      SOLUTION
      placeholders: %w[Double Total sum],
      unchanged: %w[⍵]
    )
  end

  def test_renames_classes_and_fields
    assert_names(
      { "solution.apln" => <<~SOLUTION },
        :Class Clock
            :Field hours
        :EndClass
      SOLUTION
      placeholders: %w[Clock hours],
      unchanged: %w[:class :field]
    )
  end

  def test_renames_interfaces
    assert_names(
      { "solution.apln" => <<~SOLUTION },
        :Interface Shape
        :EndInterface
      SOLUTION
      placeholders: %w[Shape],
      unchanged: %w[:interface :endinterface]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
         result←Count items
         result←0
        again: →(result<10)/again
      SOLUTION
      placeholders: %w[result Count items again],
      unchanged: %w[→]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<-'SOLUTION',
 result←Count items
 result←0
 :For item :In items
     result+←item
 :EndFor
      SOLUTION
      placeholders: %w[result Count items item],
      unchanged: %w[:for :in]
    )
  end

  def test_renames_members_of_array_notation
    assert_names(
      <<~SOLUTION,
        person←(name:'Ada' ⋄ age:36)
        ⎕←person.name
      SOLUTION
      placeholders: %w[person name age],
      unchanged: %w[⎕]
    )
  end

  def test_renames_names_in_a_destructuring_assignment
    assert_names(
      <<~SOLUTION,
        first second←1 2
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[1 2]
    )
  end

  def test_renames_names_in_a_dyadic_operator_header
    assert_names(
      <<-'SOLUTION',
 result←(fn Then gn) item
 result←gn fn item
      SOLUTION
      placeholders: %w[result fn Then gn item],
      unchanged: %w[←]
    )
  end

  def test_renames_names_in_a_modified_assignment
    assert_names(
      <<~SOLUTION,
        total+←items
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[items +]
    )
  end

  def test_renames_names_in_a_monadic_operator_header
    assert_names(
      <<-'SOLUTION',
 result←(fn Twice) item
 result←fn fn item
      SOLUTION
      placeholders: %w[result fn Twice item],
      unchanged: %w[←]
    )
  end

  def test_renames_names_in_a_traditional_function_header
    assert_names(
      <<-'SOLUTION',
 result←{left} Add (first second);sum
 sum←first+second
 result←sum
      SOLUTION
      placeholders: %w[result left Add first second sum],
      unchanged: %w[+]
    )
  end

  def test_renames_names_in_an_indexed_assignment
    assert_names(
      <<~SOLUTION,
        grid[row;column]←items
      SOLUTION
      placeholders: %w[grid],
      unchanged: %w[row column items]
    )
  end

  def test_renames_names_in_nested_destructuring
    assert_names(
      <<~SOLUTION,
        (first (second third))←items
      SOLUTION
      placeholders: %w[first second third],
      unchanged: %w[items]
    )
  end

  def test_renames_namespaces_and_functions
    assert_names(
      { "solution.apln" => <<~SOLUTION },
        :Namespace HighScores
            Latest←{⊃⌽⍵}
        :EndNamespace
      SOLUTION
      placeholders: %w[HighScores Latest],
      unchanged: %w[⊃ ⌽ ⍵]
    )
  end

  def test_renames_properties
    assert_names(
      { "solution.apln" => <<~SOLUTION },
        :Class Clock
            :Property Minutes
            :Access Public
            ∇ result←get
              result←1
            ∇
            :EndProperty
        :EndClass
      SOLUTION
      placeholders: %w[Clock Minutes result get],
      unchanged: %w[Public]
    )
  end
end
