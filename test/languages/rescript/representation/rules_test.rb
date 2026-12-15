require "test_helper"

class RescriptRepresentationRulesTest < RosettaTest
  track "rescript"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      let greet = name => "hello
    SOLUTION
  end

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /* Adds two numbers */
      let add = (left, right) => left + right
    SOLUTION
      let add = (left, right) => left + right
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      let add = (left, right) => {
        // the sum
        left + right
      }
    SOLUTION
      let add = (left, right) => {
        left + right
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      open Belt

      let size = items => Array.length(items)
    SOLUTION
      let size = items => Array.length(items)
    SAME
  end

  def test_ignores_interface_files
    solution = { "Leap.res" => <<~LEAP, "Leap.resi" => <<~LEAP_2 }
      let leapYear = year => mod(year, 4) == 0
    LEAP
      let leapYear: int => bool
    LEAP_2
    same = { "Leap.res" => <<~LEAP }
      let leapYear = year => mod(year, 4) == 0
    LEAP
    assert_same_representation solution, same
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      let describe = count =>
        switch count {
        | 0 => "none"
        | _ => "some"
        }
    SOLUTION
      let describe = count => switch count { | 0 => "none" | _ => "some" }
    SAME
  end

  def test_ignores_the_keyword_of_a_guard
    assert_same_representation <<~SOLUTION, <<~SAME
      let describe = count => switch count { | number when number > 1 => 1 | _ => 0 }
    SOLUTION
      let describe = count => switch count { | number if number > 1 => 1 | _ => 0 }
    SAME
  end

  def test_keeps_equality_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let same = count => count == 1
    SOLUTION
      let same = count => count === 1
    DIFFERENT
  end

  def test_keeps_includes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      include Belt

      let size = items => Array.length(items)
    SOLUTION
      let size = items => Array.length(items)
    DIFFERENT
  end

  def test_keeps_mutable_fields
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      type counter = {mutable count: int}
    SOLUTION
      type counter = {count: int}
    DIFFERENT
  end

  def test_keeps_one_parameter_apart_from_two
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let next = count => count
    SOLUTION
      let next = (count, step) => count
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let next = count => count + 1
    SOLUTION
      let next = count => count - 1
    DIFFERENT
  end

  def test_keeps_optional_labels_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let size = area(~width)
    SOLUTION
      let size = area(~width?)
    DIFFERENT
  end

  def test_keeps_polymorphic_variants_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let colour = #red
    SOLUTION
      let colour = #green
    DIFFERENT
  end

  def test_keeps_rec
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let rec double = count => count * 2
    SOLUTION
      let double = count => count * 2
    DIFFERENT
  end

  def test_keeps_swapped_fields_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let {name, age} = person
    SOLUTION
      let {name: age, age: name} = person
    DIFFERENT
  end

  def test_keeps_the_fast_pipe_apart_from_a_call
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let show = count => count->print
    SOLUTION
      let show = count => print(count)
    DIFFERENT
  end

  def test_keeps_the_fast_pipe_apart_from_the_pipe
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let show = count => count->print
    SOLUTION
      let show = count => count |> print
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let minus = (left, right) => left - right
    SOLUTION
      let minus = (left, right) => right - left
    DIFFERENT
  end

  def test_keeps_to_apart_from_downto
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let show = () => for i in 1 to 3 { print(i) }
    SOLUTION
      let show = () => for i in 1 downto 3 { print(i) }
    DIFFERENT
  end

  def test_keeps_wildcards
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let describe = count => switch count { | 0 => 1 | _ => 2 }
    SOLUTION
      let describe = count => switch count { | 0 => 1 | other => 2 }
    DIFFERENT
  end
end
