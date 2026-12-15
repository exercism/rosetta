require "test_helper"

class OCamlRepresentationRulesTest < RosettaTest
  track "ocaml"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      let add = (
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      let add left right =
        (* the sum *)
        left + right
    SOLUTION
      let add left right =
        left + right
    SAME
  end

  def test_drops_docs
    assert_same_representation <<~SOLUTION, <<~SAME
      (** Adds two numbers *)
      let add left right = left + right
    SOLUTION
      let add left right = left + right
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      open Base
      open! Core

      let reverse = List.rev
    SOLUTION
      let reverse = List.rev
    SAME
  end

  def test_ignores_double_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      let one = 1;;
      let two = 2;;
    SOLUTION
      let one = 1
      let two = 2
    SAME
  end

  def test_ignores_interface_files
    solution = { "leap.ml" => <<~LEAP, "leap.mli" => <<~LEAP_2 }
      let leap_year year = year mod 4 = 0
    LEAP
      val leap_year : int -> bool
    LEAP_2
    same = { "leap.ml" => <<~LEAP }
      let leap_year year = year mod 4 = 0
    LEAP
    assert_same_representation solution, same
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      let describe count =
        match count with
        | 0 -> "none"
        | _ -> "some"
    SOLUTION
      let describe count = match count with 0 -> "none" | _ -> "some"
    SAME
  end

  def test_ignores_the_bar_before_the_first_case
    assert_same_representation <<~SOLUTION, <<~SAME
      let describe count = match count with | 0 -> "none" | _ -> "some"
    SOLUTION
      let describe count = match count with 0 -> "none" | _ -> "some"
    SAME
  end

  def test_ignores_the_bar_before_the_first_constructor
    assert_same_representation <<~SOLUTION, <<~SAME
      type colour = | Red | Green
    SOLUTION
      type colour = Red | Green
    SAME
  end

  def test_ignores_the_form_of_local_opens
    assert_same_representation <<~SOLUTION, <<~SAME
      let last items = let open List in rev items
    SOLUTION
      let last items = List.(rev items)
    SAME
  end

  def test_ignores_trailing_semicolons_in_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      let items = [1; 2;]
    SOLUTION
      let items = [1; 2]
    SAME
  end

  def test_keeps_a_tuple_argument_apart_from_two_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      type point = Point of (int * int)
    SOLUTION
      type point = Point of int * int
    DIFFERENT
  end

  def test_keeps_comparisons_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let different left = left <> 1
    SOLUTION
      let different left = left = 1
    DIFFERENT
  end

  def test_keeps_labels_apart_from_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let area ~width = width * width
    SOLUTION
      let area width = width * width
    DIFFERENT
  end

  def test_keeps_local_opens
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let last items = let open List in rev items
    SOLUTION
      let last items = rev items
    DIFFERENT
  end

  def test_keeps_mutable_fields
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      type counter = { mutable count : int }
    SOLUTION
      type counter = { count : int }
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let next count = count + 1
    SOLUTION
      let next count = count - 1
    DIFFERENT
  end

  def test_keeps_optional_labels_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let area ~width = width * width
    SOLUTION
      let area ?width = width * width
    DIFFERENT
  end

  def test_keeps_polymorphic_variants_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let colour = `Red
    SOLUTION
      let colour = `Green
    DIFFERENT
  end

  def test_keeps_rec
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let rec double count = count * 2
    SOLUTION
      let double count = count * 2
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let minus left right = left - right
    SOLUTION
      let minus left right = right - left
    DIFFERENT
  end

  def test_keeps_to_apart_from_downto
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let show () = for i = 1 to 3 do print i done
    SOLUTION
      let show () = for i = 1 downto 3 do print i done
    DIFFERENT
  end
end
