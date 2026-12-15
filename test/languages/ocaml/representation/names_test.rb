require "test_helper"

class OCamlRepresentationNamesTest < RosettaTest
  track "ocaml"

  def test_keeps_labels_passed_to_library_functions
    assert_names(
      <<~SOLUTION,
        let shout names = List.map ~f:String.uppercase names
      SOLUTION
      placeholders: %w[shout names],
      unchanged: %w[f List map String uppercase]
    )
  end

  def test_keeps_library_modules
    assert_names(
      <<~SOLUTION,
        let first = List.hd
      SOLUTION
      placeholders: %w[first],
      unchanged: %w[List hd]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        let next = succ
      SOLUTION
      placeholders: %w[next],
      unchanged: %w[succ]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        let show = print_endline
      SOLUTION
      placeholders: %w[show],
      unchanged: %w[print_endline]
    )
  end

  def test_keeps_uses_of_imports
    assert_names(
      <<~SOLUTION,
        open Base

        let reverse = List.rev
      SOLUTION
      placeholders: %w[reverse],
      unchanged: %w[List rev]
    )
  end

  def test_keeps_which_module_a_local_open_opens
    assert_names(
      <<~SOLUTION,
        let last items = List.(rev items)
      SOLUTION
      placeholders: %w[last items],
      unchanged: %w[List rev]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class counter = object end
        let tally = new counter
      SOLUTION
      placeholders: %w[counter tally],
      unchanged: []
    )
  end

  def test_renames_constructors
    assert_names(
      <<~SOLUTION,
        type shape = Circle of float
        let radius (Circle r) = r
      SOLUTION
      placeholders: %w[shape Circle radius r],
      unchanged: %w[float]
    )
  end

  def test_renames_declared_values
    assert_names(
      <<~SOLUTION,
        module type Shape = sig
          val area : int -> int
        end
      SOLUTION
      placeholders: %w[Shape area],
      unchanged: %w[int]
    )
  end

  def test_renames_exceptions
    assert_names(
      <<~SOLUTION,
        exception Oops of string
        let fail () = raise (Oops "bad")
      SOLUTION
      placeholders: %w[Oops fail],
      unchanged: %w[raise string]
    )
  end

  def test_renames_external_values
    assert_names(
      <<~SOLUTION,
        external area : int -> int = "area"
      SOLUTION
      placeholders: %w[area],
      unchanged: %w[int]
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

  def test_renames_functor_parameters
    assert_names(
      <<~SOLUTION,
        module Make (Item : Shape) = struct
          let v = Item.area
        end
      SOLUTION
      placeholders: %w[Make Item v],
      unchanged: %w[Shape area]
    )
  end

  def test_renames_instance_variables
    assert_names(
      <<~SOLUTION,
        class counter = object
          val mutable count = 0
          method incr = count <- count + 1
        end
      SOLUTION
      placeholders: %w[counter count incr],
      unchanged: []
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        let area ~width ?(height = 1) ~depth:long () = width * height * long
      SOLUTION
      placeholders: %w[area width height depth long],
      unchanged: []
    )
  end

  def test_renames_local_values
    assert_names(
      <<~SOLUTION,
        let leap_year year =
          let divisible_by n = year mod n = 0 in
          divisible_by 4
      SOLUTION
      placeholders: %w[leap_year year divisible_by n],
      unchanged: []
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        let show () = for i = 0 to 3 do print i done
      SOLUTION
      placeholders: %w[show i],
      unchanged: %w[print]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        class counter = object
          method incr = 1
        end
        let next = (new counter)#incr
      SOLUTION
      placeholders: %w[counter incr next],
      unchanged: []
    )
  end

  def test_renames_module_types
    assert_names(
      <<~SOLUTION,
        module type Shape = sig end
      SOLUTION
      placeholders: %w[Shape],
      unchanged: []
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        module Counter = struct
          let start = 0
        end
        let first = Counter.start
      SOLUTION
      placeholders: %w[Counter start first],
      unchanged: []
    )
  end

  def test_renames_names_in_anonymous_functions
    assert_names(
      <<~SOLUTION,
        let double = List.map (fun count -> count * 2)
      SOLUTION
      placeholders: %w[double count],
      unchanged: %w[List map]
    )
  end

  def test_renames_names_in_match_cases
    assert_names(
      <<~SOLUTION,
        let tail items = match items with
          | head :: rest -> rest
          | [] -> []
      SOLUTION
      placeholders: %w[tail items head rest],
      unchanged: []
    )
  end

  def test_renames_operators_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        let ( +! ) left right = left + right
        let total = 1 +! 2
      SOLUTION
      placeholders: %w[+! left right total],
      unchanged: []
    )
  end

  def test_renames_record_fields
    assert_names(
      <<~SOLUTION,
        type point = { across : int; mutable up : int }
      SOLUTION
      placeholders: %w[point across up],
      unchanged: %w[int]
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        type 'a tree = Leaf | Node of 'a tree * 'a * 'a tree
      SOLUTION
      placeholders: %w['a tree Leaf Node],
      unchanged: []
    )
  end

  def test_renames_type_variables_in_annotations
    assert_names(
      <<~SOLUTION,
        let first (items : 'a list) = List.hd items
      SOLUTION
      placeholders: %w[first items 'a],
      unchanged: %w[list List hd]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        type shape = Circle | Square
      SOLUTION
      placeholders: %w[shape Circle Square],
      unchanged: []
    )
  end

  def test_renames_values
    assert_names(
      <<~SOLUTION,
        let limit = 4
        let small count = count < limit
      SOLUTION
      placeholders: %w[limit small count],
      unchanged: []
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        let keep items = match items with
          | Some [] as whole -> whole
          | _ -> None
      SOLUTION
      placeholders: %w[keep items whole],
      unchanged: %w[Some None]
    )
  end

  def test_renames_variables_in_patterns
    assert_names(
      <<~SOLUTION,
        let (first, second) = pair
      SOLUTION
      placeholders: %w[first second],
      unchanged: []
    )
  end

  def test_renames_variables_in_record_patterns
    assert_names(
      <<~SOLUTION,
        let area { width; height = tall } = width * tall
      SOLUTION
      placeholders: %w[area width tall],
      unchanged: %w[height]
    )
  end
end
