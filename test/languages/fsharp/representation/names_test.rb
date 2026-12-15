require "test_helper"

class FSharpRepresentationNamesTest < RosettaTest
  track "fsharp"

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        let items numbers = List.sum numbers
      SOLUTION
      placeholders: %w[items numbers],
      unchanged: %w[List sum]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        let show items = List.map string items |> Some
      SOLUTION
      placeholders: %w[show items],
      unchanged: %w[List map string Some]
    )
  end

  def test_keeps_underscore_as_the_self_identifier
    assert_names(
      <<~SOLUTION,
        type Box() =
            member _.Length = 1
      SOLUTION
      placeholders: %w[Box Length],
      unchanged: %w[_]
    )
  end

  def test_keeps_union_cases_in_parameters
    assert_names(
      <<~SOLUTION,
        let unwrap (Some count) = count
      SOLUTION
      placeholders: %w[unwrap count],
      unchanged: %w[Some]
    )
  end

  def test_keeps_wildcards
    assert_names(
      <<~SOLUTION,
        let first (count, _) = count
      SOLUTION
      placeholders: %w[first count],
      unchanged: %w[_]
    )
  end

  def test_renames_abstract_members
    assert_names(
      <<~SOLUTION,
        type Shape =
            abstract member Area: float
      SOLUTION
      placeholders: %w[Shape Area],
      unchanged: %w[float]
    )
  end

  def test_renames_active_patterns
    assert_names(
      <<~SOLUTION,
        let (|Even|Odd|) number = if number % 2 = 0 then Even else Odd
      SOLUTION
      placeholders: %w[Even Odd number],
      unchanged: []
    )
  end

  def test_renames_capitalised_values
    assert_names(
      <<~SOLUTION,
        let Total = 1
      SOLUTION
      placeholders: %w[Total],
      unchanged: []
    )
  end

  def test_renames_enum_cases
    assert_names(
      <<~SOLUTION,
        type Colour =
            | Red = 1
            | Blue = 2
        let colour = Colour.Red
      SOLUTION
      placeholders: %w[Colour Red Blue colour],
      unchanged: []
    )
  end

  def test_renames_exceptions
    assert_names(
      <<~SOLUTION,
        exception Oops of string
        let fail = Oops "bad"
      SOLUTION
      placeholders: %w[Oops fail],
      unchanged: %w[string]
    )
  end

  def test_renames_for_in_loops
    assert_names(
      <<~SOLUTION,
        let show items =
            for item in items do
                printfn "%d" item
      SOLUTION
      placeholders: %w[show items item],
      unchanged: %w[printfn]
    )
  end

  def test_renames_for_to_loops
    assert_names(
      <<~SOLUTION,
        let show total =
            for index = 0 to total do
                printfn "%d" index
      SOLUTION
      placeholders: %w[show total index],
      unchanged: %w[printfn]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        let add left right = left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end

  def test_renames_functions_in_nested_modules_where_called
    assert_names(
      <<~SOLUTION,
        module Inner =
            let double count = count * 2
        let result = Inner.double 1
      SOLUTION
      placeholders: %w[Inner double count result],
      unchanged: []
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        let add = fun left right -> left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        let sum items = List.sum items
      SOLUTION
      placeholders: %w[sum items],
      unchanged: %w[List]
    )
  end

  def test_renames_members_and_the_self_identifier
    assert_names(
      <<~SOLUTION,
        type Counter(start: int) =
            member this.Total = start
      SOLUTION
      placeholders: %w[Counter start this Total],
      unchanged: %w[int]
    )
  end

  def test_renames_members_named_like_library_members
    assert_names(
      <<~SOLUTION,
        type Box() =
            member this.Length = 1
      SOLUTION
      placeholders: %w[Box this Length],
      unchanged: []
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        module Shop.Counter
        let count = 1
      SOLUTION
      placeholders: %w[Shop Counter count],
      unchanged: []
    )
  end

  def test_renames_namespaces
    assert_names(
      <<~SOLUTION,
        namespace Shop
        module Counter =
            let count = 1
      SOLUTION
      placeholders: %w[Shop Counter count],
      unchanged: []
    )
  end

  def test_renames_nested_functions
    assert_names(
      <<~SOLUTION,
        let total left =
            let inner right = left + right
            inner
      SOLUTION
      placeholders: %w[total left inner right],
      unchanged: []
    )
  end

  def test_renames_records
    assert_names(
      <<~SOLUTION,
        type Person = { Name: string }
        let person = { Name = "Ann" }
        let name = person.Name
      SOLUTION
      placeholders: %w[Person Name person name],
      unchanged: %w[string]
    )
  end

  def test_renames_tuple_parameters
    assert_names(
      <<~SOLUTION,
        let add (left, right) = left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end

  def test_renames_type_checks_with_as
    assert_names(
      <<~SOLUTION,
        let describe value =
            match value with
            | :? string as text -> text
            | _ -> ""
      SOLUTION
      placeholders: %w[describe value text],
      unchanged: %w[string]
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        let first (items: 'item list) = items
      SOLUTION
      placeholders: %w[first items item],
      unchanged: %w[list]
    )
  end

  def test_renames_typed_parameters
    assert_names(
      <<~SOLUTION,
        let double (count: int) = count * 2
      SOLUTION
      placeholders: %w[double count],
      unchanged: %w[int]
    )
  end

  def test_renames_union_cases_and_fields
    assert_names(
      <<~SOLUTION,
        type Shape =
            | Circle of radius: float
            | Square of float
        let area = Circle 1.0
      SOLUTION
      placeholders: %w[Shape Circle radius Square area],
      unchanged: %w[float]
    )
  end

  def test_renames_use_variables
    assert_names(
      <<~SOLUTION,
        let read path =
            use reader = File.OpenText path
            reader
      SOLUTION
      placeholders: %w[read path reader],
      unchanged: %w[File OpenText]
    )
  end

  def test_renames_values
    assert_names(
      <<~SOLUTION,
        let count = 1
        let total = count + 1
      SOLUTION
      placeholders: %w[count total],
      unchanged: []
    )
  end

  def test_renames_variables_in_list_patterns
    assert_names(
      <<~SOLUTION,
        let first items =
            match items with
            | head :: tail as all -> head
            | [] -> 0
      SOLUTION
      placeholders: %w[first items head tail all],
      unchanged: []
    )
  end

  def test_renames_variables_in_patterns
    assert_names(
      <<~SOLUTION,
        let size shape =
            match shape with
            | Some count -> count
            | None -> 0
      SOLUTION
      placeholders: %w[size shape count],
      unchanged: %w[Some None]
    )
  end
end
