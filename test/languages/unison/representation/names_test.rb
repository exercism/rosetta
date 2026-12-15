require "test_helper"

class UnisonRepresentationNamesTest < RosettaTest
  track "unison"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      add : Nat -> Nat -> Nat
      add left right = left + right
    SOLUTION
      plus : Nat -> Nat -> Nat
      plus first second = first + second
    SAME
  end

  def test_keeps_library_constructors
    assert_names(
      <<~SOLUTION,
        rank : Ordering -> Nat
        rank = cases
          Less -> 1
          Greater -> 2
      SOLUTION
      placeholders: %w[rank],
      unchanged: %w[Less Greater Ordering Nat]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        increase : [Nat] -> [Nat]
        increase items = List.map Nat.increment items
      SOLUTION
      placeholders: %w[increase items],
      unchanged: %w[Nat List map increment]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        add : Nat -> Nat -> Nat
        add left right = left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[Nat]
    )
  end

  def test_keeps_constructors_in_patterns
    assert_names(
      <<~SOLUTION,
        rank : Nat -> Nat -> Nat
        rank left right = match Nat.compare left right with
          Less -> 1
          _ -> 0
      SOLUTION
      placeholders: %w[rank left right],
      unchanged: %w[Nat compare Less]
    )
  end

  def test_keeps_namespaces_of_names
    assert_names(
      <<~SOLUTION,
        leap.leap : Nat -> Boolean
        leap.leap year = Nat.mod year 4 == 0
      SOLUTION
      placeholders: %w[leap year],
      unchanged: %w[leap Nat mod]
    )
  end

  def test_renames_abilities_and_operations
    assert_names(
      <<~SOLUTION,
        ability Emit item where
          emit : item -> ()
      SOLUTION
      placeholders: %w[Emit item emit],
      unchanged: []
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        increment : [Nat] -> [Nat]
        increment items = List.map (item -> item + 1) items
      SOLUTION
      placeholders: %w[increment items item],
      unchanged: %w[Nat List map]
    )
  end

  def test_renames_local_functions
    assert_names(
      <<~SOLUTION,
        leap : Nat -> Boolean
        leap year =
          divisibleBy count = Nat.mod year count == 0
          divisibleBy 4
      SOLUTION
      placeholders: %w[leap year divisibleBy count],
      unchanged: %w[Nat mod]
    )
  end

  def test_renames_record_fields
    assert_names(
      <<~SOLUTION,
        type Point = { horizontal : Nat }
      SOLUTION
      placeholders: %w[Point horizontal],
      unchanged: %w[Nat]
    )
  end

  def test_renames_type_variables_in_lists
    assert_names(
      <<~SOLUTION,
        first : [element] -> Optional element
        first items = List.head items
      SOLUTION
      placeholders: %w[first element items],
      unchanged: %w[Optional List head]
    )
  end

  def test_renames_type_variables_in_types
    assert_names(
      <<~SOLUTION,
        type Box element = Wrap element
      SOLUTION
      placeholders: %w[Box element Wrap],
      unchanged: []
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        same : element -> element
        same item = item
      SOLUTION
      placeholders: %w[same element item],
      unchanged: []
    )
  end

  def test_renames_types_and_constructors
    assert_names(
      <<~SOLUTION,
        type Shape = Circle Float | Square Float
      SOLUTION
      placeholders: %w[Shape Circle Square],
      unchanged: %w[Float]
    )
  end

  def test_renames_variables_in_ability_patterns
    assert_names(
      <<~SOLUTION,
        run : Request {Emit Nat} () -> ()
        run = cases
          { emit item -> next } -> run (next ())
          { _ } -> ()
      SOLUTION
      placeholders: %w[run item next],
      unchanged: %w[Request Nat]
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        keep : Optional Nat -> Optional Nat
        keep = cases
          whole@(Some value) -> whole
          None -> None
      SOLUTION
      placeholders: %w[keep whole value],
      unchanged: %w[Optional Nat Some None]
    )
  end

  def test_renames_variables_in_list_patterns
    assert_names(
      <<~SOLUTION,
        first : [Nat] -> Nat
        first = cases
          item +: rest -> item
          [] -> 0
      SOLUTION
      placeholders: %w[first item rest],
      unchanged: %w[Nat]
    )
  end

  def test_renames_variables_in_patterns
    assert_names(
      <<~SOLUTION,
        first : Optional Nat -> Nat
        first = cases
          Some value -> value
          None -> 0
      SOLUTION
      placeholders: %w[first value],
      unchanged: %w[Optional Nat Some None]
    )
  end
end
