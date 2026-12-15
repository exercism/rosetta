require "test_helper"

class SMLRepresentationNamesTest < RosettaTest
  track "sml"

  def test_keeps_basis_constructors
    assert_names(
      <<~SOLUTION,
        fun flip true = SOME 1
          | flip false = NONE
      SOLUTION
      placeholders: %w[flip],
      unchanged: %w[true false SOME NONE]
    )
  end

  def test_keeps_basis_exceptions
    assert_names(
      <<~SOLUTION,
        fun fail _ = raise Fail "no"
      SOLUTION
      placeholders: %w[fail],
      unchanged: %w[Fail]
    )
  end

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        val upper = Char.toUpper
      SOLUTION
      placeholders: %w[upper],
      unchanged: %w[Char toUpper]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        val first = List.hd
      SOLUTION
      placeholders: %w[first],
      unchanged: %w[List hd]
    )
  end

  def test_renames_constructors_in_patterns
    assert_names(
      <<~SOLUTION,
        datatype shape = Circle of real
        fun size (Circle radius) = radius
      SOLUTION
      placeholders: %w[shape Circle size radius],
      unchanged: %w[real]
    )
  end

  def test_renames_datatype_copies
    assert_names(
      <<~SOLUTION,
        datatype ordering = datatype General.order
      SOLUTION
      placeholders: %w[ordering],
      unchanged: %w[General order]
    )
  end

  def test_renames_datatypes_and_constructors
    assert_names(
      <<~SOLUTION,
        datatype shape = Circle of real | Square of real
      SOLUTION
      placeholders: %w[shape Circle Square],
      unchanged: %w[real]
    )
  end

  def test_renames_exceptions
    assert_names(
      <<~SOLUTION,
        exception Oops of string
        fun fail () = raise Oops "no"
      SOLUTION
      placeholders: %w[Oops fail],
      unchanged: %w[string]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        fun add (left, right) = left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end

  def test_renames_functors_and_parameters
    assert_names(
      <<~SOLUTION,
        functor Make (Counter : COUNTER) = struct val first = Counter.start end
        structure Zero = Make (ZeroCounter)
      SOLUTION
      placeholders: %w[Make Counter first Zero],
      unchanged: %w[COUNTER ZeroCounter]
    )
  end

  def test_renames_infix_functions
    assert_names(
      <<~SOLUTION,
        fun left ++ right = left + right
      SOLUTION
      placeholders: %w[left ++ right],
      unchanged: []
    )
  end

  def test_renames_local_functions
    assert_names(
      <<~SOLUTION,
        fun leap year =
          let fun divisible by = year mod by = 0
          in divisible 4 end
      SOLUTION
      placeholders: %w[leap year divisible by],
      unchanged: %w[mod]
    )
  end

  def test_renames_names_in_signatures
    assert_names(
      <<~SOLUTION,
        signature SHAPE = sig
          datatype kind = Circle of real
          type size
          exception Oops
          val area : kind -> size
        end
      SOLUTION
      placeholders: %w[SHAPE kind Circle size Oops area],
      unchanged: %w[real]
    )
  end

  def test_renames_operators_after_op
    assert_names(
      <<~SOLUTION,
        val op& = Word.andb
      SOLUTION
      placeholders: %w[&],
      unchanged: %w[Word andb]
    )
  end

  def test_renames_record_labels
    assert_names(
      <<~SOLUTION,
        val box = {width = 1, height = 2}
      SOLUTION
      placeholders: %w[box width height],
      unchanged: []
    )
  end

  def test_renames_record_labels_in_patterns
    assert_names(
      <<~SOLUTION,
        fun area {width = w, height = h} = w * h
      SOLUTION
      placeholders: %w[area width w height h],
      unchanged: []
    )
  end

  def test_renames_record_labels_in_types
    assert_names(
      <<~SOLUTION,
        type box = {width : int, height : int}
      SOLUTION
      placeholders: %w[box width height],
      unchanged: %w[int]
    )
  end

  def test_renames_signatures
    assert_names(
      <<~SOLUTION,
        signature COUNTER = sig val start : int end
        structure Counter : COUNTER = struct val start = 0 end
      SOLUTION
      placeholders: %w[COUNTER start Counter],
      unchanged: %w[int]
    )
  end

  def test_renames_structures
    assert_names(
      <<~SOLUTION,
        structure Counter = struct val start = 0 end
        val first = Counter.start
      SOLUTION
      placeholders: %w[Counter start first],
      unchanged: []
    )
  end

  def test_renames_type_abbreviations
    assert_names(
      <<~SOLUTION,
        type size = int
        val empty : size = 0
      SOLUTION
      placeholders: %w[size empty],
      unchanged: %w[int]
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        datatype 'a tree = Leaf | Node of 'a tree * 'a * 'a tree
      SOLUTION
      placeholders: %w['a tree Leaf Node],
      unchanged: []
    )
  end

  def test_renames_type_variables_in_types
    assert_names(
      <<~SOLUTION,
        fun first (items : 'a list) = hd items
      SOLUTION
      placeholders: %w[first items 'a],
      unchanged: %w[list hd]
    )
  end

  def test_renames_values
    assert_names(
      <<~SOLUTION,
        val limit = 4
        val doubled = limit * 2
      SOLUTION
      placeholders: %w[limit doubled],
      unchanged: []
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        fun copy (whole as first :: rest) = whole
      SOLUTION
      placeholders: %w[copy whole first rest],
      unchanged: []
    )
  end

  def test_renames_variables_in_case
    assert_names(
      <<~SOLUTION,
        val first = case items of head :: rest => head | [] => 0
      SOLUTION
      placeholders: %w[first head rest],
      unchanged: %w[items]
    )
  end

  def test_renames_variables_in_fn
    assert_names(
      <<~SOLUTION,
        val double = fn count => count * 2
      SOLUTION
      placeholders: %w[double count],
      unchanged: []
    )
  end

  def test_renames_variables_in_list_patterns
    assert_names(
      <<~SOLUTION,
        fun head (first :: rest) = first
      SOLUTION
      placeholders: %w[head first rest],
      unchanged: []
    )
  end

  def test_renames_variables_in_tuple_patterns
    assert_names(
      <<~SOLUTION,
        val (first, second) = pair
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[pair]
    )
  end
end
