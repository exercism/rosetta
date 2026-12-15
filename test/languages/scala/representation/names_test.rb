require "test_helper"

class ScalaRepresentationNamesTest < RosettaTest
  track "scala"

  def test_renames_a_backticked_name_in_a_pattern_with_the_name_it_refers_to
    assert_names(
      <<~SOLUTION,
        def describe(item: Option[Int], limit: Int) = item match
          case Some(`limit`) => 1
      SOLUTION
      placeholders: %w[describe item limit],
      unchanged: %w[Option Int Some]
    )
  end

  def test_renames_captures_in_patterns
    assert_names(
      <<~SOLUTION,
        def describe(item: Any) = item match
          case whole @ List(_) => whole
      SOLUTION
      placeholders: %w[describe item whole],
      unchanged: %w[Any List]
    )
  end

  def test_renames_case_classes_and_fields
    assert_names(
      <<~SOLUTION,
        case class Point(left: Int, right: Int)
      SOLUTION
      placeholders: %w[Point left right],
      unchanged: %w[Int]
    )
  end

  def test_renames_declared_values
    assert_names(
      <<~SOLUTION,
        abstract class Shape:
          val size: Int
      SOLUTION
      placeholders: %w[Shape size],
      unchanged: %w[Int]
    )
  end

  def test_renames_enums_and_cases
    assert_names(
      <<~SOLUTION,
        enum Color:
          case Red, Green
          case Rgb(red: Int)
      SOLUTION
      placeholders: %w[Color Red Green Rgb red],
      unchanged: %w[Int]
    )
  end

  def test_renames_fold_parameters
    assert_names(
      <<~SOLUTION,
        val total = items.foldLeft(0)((sum, item) => sum + item)
      SOLUTION
      placeholders: %w[total sum item],
      unchanged: %w[foldLeft]
    )
  end

  def test_renames_givens
    assert_names(
      <<~SOLUTION,
        given order: Ordering[Int] = Ordering.Int
      SOLUTION
      placeholders: %w[order],
      unchanged: %w[Ordering Int]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        val doubled = items.map(item => item * 2)
      SOLUTION
      placeholders: %w[doubled item],
      unchanged: %w[map]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        def sum(count: Int) = count
        val total = List(1).sum
      SOLUTION
      placeholders: %w[sum count total],
      unchanged: %w[Int List]
    )
  end

  def test_renames_method_declarations
    assert_names(
      <<~SOLUTION,
        abstract class Shape:
          def area(width: Int): Int
      SOLUTION
      placeholders: %w[Shape area width],
      unchanged: %w[Int]
    )
  end

  def test_renames_method_type_parameters
    assert_names(
      <<~SOLUTION,
        def first[Item](items: List[Item]) = items.head
      SOLUTION
      placeholders: %w[first Item items],
      unchanged: %w[List head]
    )
  end

  def test_renames_methods_and_parameters
    assert_names(
      <<~SOLUTION,
        def add(left: Int, right: Int) = left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[Int]
    )
  end

  def test_renames_names_bound_by_for_generators
    assert_names(
      <<~SOLUTION,
        val doubled = for ((name, count) <- pairs; twice = count * 2) yield twice
      SOLUTION
      placeholders: %w[doubled name count twice],
      unchanged: %w[pairs]
    )
  end

  def test_renames_objects
    assert_names(
      <<~SOLUTION,
        object Maths
      SOLUTION
      placeholders: %w[Maths],
      unchanged: %w[]
    )
  end

  def test_renames_operators
    assert_names(
      <<~SOLUTION,
        extension (left: Int) def |+|(right: Int) = left + right
      SOLUTION
      placeholders: %w[left |+| right],
      unchanged: %w[Int]
    )
  end

  def test_renames_several_variables_defined_together
    assert_names(
      <<~SOLUTION,
        var left, right = 0
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[]
    )
  end

  def test_renames_traits_and_type_parameters
    assert_names(
      <<~SOLUTION,
        trait Box[+Item, -Key]
      SOLUTION
      placeholders: %w[Box Item Key],
      unchanged: %w[]
    )
  end

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        type Grid = List[List[Int]]
      SOLUTION
      placeholders: %w[Grid],
      unchanged: %w[List Int]
    )
  end

  def test_renames_typed_patterns
    assert_names(
      <<~SOLUTION,
        def describe(item: Any) = item match
          case count: Int => count
      SOLUTION
      placeholders: %w[describe item count],
      unchanged: %w[Any Int]
    )
  end

  def test_renames_values_and_variables
    assert_names(
      <<~SOLUTION,
        val count = 1
        var total = 2
      SOLUTION
      placeholders: %w[count total],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_case_patterns
    assert_names(
      <<~SOLUTION,
        def head(items: List[Option[Int]]) = items match
          case Some(count) :: rest => count
      SOLUTION
      placeholders: %w[head items count rest],
      unchanged: %w[List Option Int]
    )
  end

  def test_renames_variables_in_tuple_patterns
    assert_names(
      <<~SOLUTION,
        val (left, right) = (1, 2)
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        def best(items: List[Int]) = items.max
      SOLUTION
      placeholders: %w[best items],
      unchanged: %w[List Int max]
    )
  end

  def test_keeps_capitalised_names_in_patterns
    assert_names(
      <<~SOLUTION,
        def describe(item: Option[Int]) = item match
          case None => 0
      SOLUTION
      placeholders: %w[describe item],
      unchanged: %w[Option Int None]
    )
  end
end
