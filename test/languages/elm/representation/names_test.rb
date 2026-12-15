require "test_helper"

class ElmRepresentationNamesTest < RosettaTest
  track "elm"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      module Shop exposing (..)


      total price tax =
          price + tax
    SOLUTION
      module Store exposing (..)


      sum left right =
          left + right
    SAME
  end

  def test_keeps_fields_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        greeting person =
            person.firstName
      SOLUTION
      placeholders: %w[greeting person],
      unchanged: %w[firstName]
    )
  end

  def test_keeps_functions_from_imports
    assert_names(
      <<~SOLUTION,
        import Dict exposing (length)


        count items =
            length items
      SOLUTION
      placeholders: %w[count items],
      unchanged: %w[length]
    )
  end

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        average items =
            toFloat (List.sum items) / toFloat (List.length items)
      SOLUTION
      placeholders: %w[average items],
      unchanged: %w[toFloat List sum length]
    )
  end

  def test_keeps_module_names_in_calls
    assert_names(
      <<~SOLUTION,
        total items =
            List.sum items
      SOLUTION
      placeholders: %w[total items],
      unchanged: %w[List sum]
    )
  end

  def test_keeps_types_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        type alias Alias =
            Name
      SOLUTION
      placeholders: %w[Alias],
      unchanged: %w[Name]
    )
  end

  def test_keeps_constrained_type_variables
    assert_names(
      <<~SOLUTION,
        double : number -> number
        double count =
            count * 2
      SOLUTION
      placeholders: %w[double count],
      unchanged: %w[number]
    )
  end

  def test_keeps_constrained_type_variables_with_digits
    assert_names(
      <<~SOLUTION,
        smaller : comparable2 -> comparable2 -> Bool
        smaller left right =
            left < right
      SOLUTION
      placeholders: %w[smaller left right],
      unchanged: %w[comparable2 Bool]
    )
  end

  def test_renames_built_in_functions_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        max count =
            count
      SOLUTION
      placeholders: %w[max count],
      unchanged: []
    )
  end

  def test_renames_built_in_types_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        type Maybe
            = Round
      SOLUTION
      placeholders: %w[Maybe Round],
      unchanged: []
    )
  end

  def test_renames_constructors
    assert_names(
      <<~SOLUTION,
        type Shape
            = Round
            | Square Int
      SOLUTION
      placeholders: %w[Shape Round Square],
      unchanged: %w[Int]
    )
  end

  def test_renames_constructors_where_they_are_used
    assert_names(
      <<~SOLUTION,
        type Shape
            = Round


        shape =
            Round
      SOLUTION
      placeholders: %w[Shape Round shape],
      unchanged: []
    )
  end

  def test_renames_custom_types
    assert_names(
      <<~SOLUTION,
        type Shape
            = Round
      SOLUTION
      placeholders: %w[Shape Round],
      unchanged: []
    )
  end

  def test_renames_extensible_record_variables
    assert_names(
      <<~SOLUTION,
        type alias Named base =
            { base | name : String }
      SOLUTION
      placeholders: %w[Named base name],
      unchanged: %w[String]
    )
  end

  def test_renames_field_accessors
    assert_names(
      <<~SOLUTION,
        type alias Person =
            { name : String }


        names people =
            List.map .name people
      SOLUTION
      placeholders: %w[Person name names people],
      unchanged: %w[String List map]
    )
  end

  def test_renames_fields_in_record_updates
    assert_names(
      <<~SOLUTION,
        type alias Person =
            { name : String }


        rename person =
            { person | name = "Bob" }
      SOLUTION
      placeholders: %w[Person name rename person],
      unchanged: %w[String]
    )
  end

  def test_renames_fields_in_records
    assert_names(
      <<~SOLUTION,
        person =
            { name = "Ann" }
      SOLUTION
      placeholders: %w[person name],
      unchanged: []
    )
  end

  def test_renames_fields_named_like_library_functions
    assert_names(
      <<~SOLUTION,
        type alias Totals =
            { sum : Int }


        totals =
            { sum = 1 }
      SOLUTION
      placeholders: %w[Totals sum totals],
      unchanged: %w[Int]
    )
  end

  def test_renames_fields_that_are_read
    assert_names(
      <<~SOLUTION,
        type alias Person =
            { name : String }


        greeting person =
            person.name
      SOLUTION
      placeholders: %w[Person name greeting person],
      unchanged: %w[String]
    )
  end

  def test_renames_fields_with_the_name_of_a_function
    assert_names(
      <<~SOLUTION,
        name =
            1


        names people =
            List.map .name people
      SOLUTION
      placeholders: %w[name names people],
      unchanged: %w[List map]
    )
  end

  def test_renames_functions_in_signatures
    solution = <<~SOLUTION
      double : Int -> Int
      double count =
          count * 2
    SOLUTION
    assert_same_representation solution, <<~SAME
      twice : Int -> Int
      twice count =
          count * 2
    SAME
    refute_same_representation solution, <<~DIFFERENT
      double : Int -> Int
      twice count =
          count * 2
    DIFFERENT
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        answer =
            42
      SOLUTION
      placeholders: %w[answer],
      unchanged: []
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~'SOLUTION',
        increment =
            \count -> count + 1
      SOLUTION
      placeholders: %w[increment count],
      unchanged: []
    )
  end

  def test_renames_let_variables
    assert_names(
      <<~SOLUTION,
        total count =
            let
                next =
                    count + 1
            in
            next
      SOLUTION
      placeholders: %w[total count next],
      unchanged: []
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        module Shop exposing (..)
      SOLUTION
      placeholders: %w[Shop],
      unchanged: []
    )
  end

  def test_renames_names_after_a_module_dot
    solution = <<~SOLUTION
      import Dict


      length items =
          Dict.length items
    SOLUTION
    assert_same_representation solution, <<~SAME
      size items =
          Dict.size items
    SAME
    refute_same_representation solution, <<~DIFFERENT
      length items =
          Dict.size items
    DIFFERENT
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        double count =
            count * 2
      SOLUTION
      placeholders: %w[double count],
      unchanged: []
    )
  end

  def test_renames_ports
    assert_names(
      <<~SOLUTION,
        port module Chat exposing (..)


        port send : String -> Cmd msg
      SOLUTION
      placeholders: %w[Chat send msg],
      unchanged: %w[String Cmd]
    )
  end

  def test_renames_record_fields
    assert_names(
      <<~SOLUTION,
        type alias Person =
            { name : String
            , age : Int
            }
      SOLUTION
      placeholders: %w[Person name age],
      unchanged: %w[String Int]
    )
  end

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        type alias Point =
            ( Int, Int )
      SOLUTION
      placeholders: %w[Point],
      unchanged: %w[Int]
    )
  end

  def test_renames_type_variables_in_signatures
    assert_names(
      <<~SOLUTION,
        first : List item -> item
        first items =
            items
      SOLUTION
      placeholders: %w[first item items],
      unchanged: %w[List]
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        type Box item
            = Box item
      SOLUTION
      placeholders: %w[Box item],
      unchanged: []
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        first (( left, _ ) as pair) =
            pair
      SOLUTION
      placeholders: %w[first left pair],
      unchanged: []
    )
  end

  def test_renames_variables_in_case_patterns
    assert_names(
      <<~SOLUTION,
        first items =
            case items of
                head :: _ ->
                    head

                [] ->
                    0
      SOLUTION
      placeholders: %w[first items head],
      unchanged: []
    )
  end

  def test_renames_variables_in_constructor_patterns
    assert_names(
      <<~SOLUTION,
        value (Box content) =
            content
      SOLUTION
      placeholders: %w[value content],
      unchanged: %w[Box]
    )
  end

  def test_renames_variables_in_list_patterns
    assert_names(
      <<~SOLUTION,
        add [ left, right ] =
            left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end

  def test_renames_variables_in_record_patterns
    assert_names(
      <<~SOLUTION,
        add { left, right } =
            left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end

  def test_renames_variables_in_tuple_patterns
    assert_names(
      <<~SOLUTION,
        add ( left, right ) =
            left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end
end
