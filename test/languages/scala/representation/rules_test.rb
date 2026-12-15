require "test_helper"

class ScalaRepresentationRulesTest < RosettaTest
  track "scala"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      object Maths:
        def add( = 1
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers
      object Maths:
        /** The sum */
        def add(left: Int, right: Int): Int = left + right /* done */
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SAME
  end

  def test_drops_imports_inside_objects
    assert_same_representation <<~SOLUTION, <<~SAME
      object Maths:
        import scala.math.abs
        def distance(left: Int, right: Int): Int = abs(left - right)
    SOLUTION
      object Maths:
        def distance(left: Int, right: Int): Int = abs(left - right)
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import scala.math.abs
      import scala.math._
      import java.time.{DayOfWeek, LocalDate}

      object Maths:
        def distance(left: Int, right: Int): Int = abs(left - right)
    SOLUTION
      object Maths:
        def distance(left: Int, right: Int): Int = abs(left - right)
    SAME
  end

  def test_ignores_backticks_around_names
    assert_same_representation <<~SOLUTION, <<~SAME
      val `count` = 1
    SOLUTION
      val count = 1
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      val items = List(1, 2,)
    SOLUTION
      val items = List(1, 2)
    SAME
  end

  def test_ignores_unicode_arrows
    assert_same_representation <<~SOLUTION, <<~SAME
      def doubled(items: List[Int]) = for item ← items yield item * 2
    SOLUTION
      def doubled(items: List[Int]) = for item <- items yield item * 2
    SAME
  end

  def test_ignores_with_between_parents
    assert_same_representation <<~SOLUTION, <<~SAME
      class Circle extends Shape with Named
    SOLUTION
      class Circle extends Shape, Named
    SAME
  end

  def test_keeps_assignments_in_for_apart_from_generators
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def doubled(items: List[Int]) = for (item <- items; twice = item * 2) yield twice
    SOLUTION
      def doubled(items: List[Int]) = for (item <- items; twice <- item * 2) yield twice
    DIFFERENT
  end

  def test_keeps_case_classes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      case class Counter(count: Int)
    SOLUTION
      class Counter(count: Int)
    DIFFERENT
  end

  def test_keeps_infix_calls_apart_from_method_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def doubled(items: List[Int]) = items map double
    SOLUTION
      def doubled(items: List[Int]) = items.map(double)
    DIFFERENT
  end

  def test_keeps_negation_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def flip(count: Int) = -count
    SOLUTION
      def flip(count: Int) = !count
    DIFFERENT
  end

  def test_keeps_procedure_syntax_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def run() = { step() }
    SOLUTION
      def run() { step() }
    DIFFERENT
  end

  def test_keeps_tuples_apart_from_grouping
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val pair = (left, right)
    SOLUTION
      val pair = (left)
    DIFFERENT
  end

  def test_keeps_using_parameters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total(using count: Int) = count
    SOLUTION
      def total(count: Int) = count
    DIFFERENT
  end

  def test_keeps_val_parameters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Counter(val count: Int)
    SOLUTION
      class Counter(count: Int)
    DIFFERENT
  end

  def test_keeps_variance_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      trait Box[+Item]
    SOLUTION
      trait Box[Item]
    DIFFERENT
  end

  def test_keeps_yield
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def doubled(items: List[Int]) = for (item <- items) yield item * 2
    SOLUTION
      def doubled(items: List[Int]) = for (item <- items) item * 2
    DIFFERENT
  end
end
