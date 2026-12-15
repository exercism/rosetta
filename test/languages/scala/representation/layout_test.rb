require "test_helper"

class ScalaRepresentationLayoutTest < RosettaTest
  track "scala"

  def test_ignores_an_indented_block_of_one_expression
    assert_same_representation <<~SOLUTION, <<~SAME
      def add(left: Int, right: Int) = left + right
    SOLUTION
      def add(left: Int, right: Int) =
        left + right
    SAME
  end

  def test_ignores_braces_and_indentation
    assert_same_representation <<~SOLUTION, <<~SAME
      object Maths {
        def add(left: Int, right: Int): Int = left + right
      }
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SAME
  end

  def test_ignores_braces_around_a_block_of_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      def double(count: Int) =
        val twice = count * 2
        twice
    SOLUTION
      def double(count: Int) = {
        val twice = count * 2
        twice
      }
    SAME
  end

  def test_ignores_braces_around_for_enumerators
    assert_same_representation <<~SOLUTION, <<~SAME
      def doubled(items: List[Int]) = for { item <- items } yield item * 2
    SOLUTION
      def doubled(items: List[Int]) = for item <- items yield item * 2
    SAME
  end

  def test_ignores_braces_around_match_cases
    assert_same_representation <<~SOLUTION, <<~SAME
      def sign(count: Int) = count match {
        case 0 => "zero"
        case _ => "other"
      }
    SOLUTION
      def sign(count: Int) = count match
        case 0 => "zero"
        case _ => "other"
    SAME
  end

  def test_ignores_brackets_around_for_enumerators
    assert_same_representation <<~SOLUTION, <<~SAME
      def doubled(items: List[Int]) = for (item <- items) yield item * 2
    SOLUTION
      def doubled(items: List[Int]) = for item <- items yield item * 2
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = (left * right) + 1
    SOLUTION
      val total = left * right + 1
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      object Maths {
        val total = add(1,   2)
        def add(left: Int, right: Int): Int = left + right
      }
    SOLUTION
      object Maths {   val total = add(1, 2)


        def add(left: Int,
                right: Int): Int =
          left + right }
    SAME
  end

  def test_ignores_old_and_new_if_syntax
    assert_same_representation <<~SOLUTION, <<~SAME
      def larger(left: Int, right: Int) = if (left > right) left else right
    SOLUTION
      def larger(left: Int, right: Int) = if left > right then left else right
    SAME
  end

  def test_ignores_old_and_new_while_syntax
    assert_same_representation <<~SOLUTION, <<~SAME
      def run(count: Int) = while (count > 0) step()
    SOLUTION
      def run(count: Int) = while count > 0 do step()
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      def total(count: Int) = {
        val twice = count * 2
        twice + 1
      }
    SOLUTION
      def total(count: Int) = { val twice = count * 2; twice + 1 }
    SAME
  end

  def test_keeps_braced_arguments_apart_from_brackets
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def doubled(items: List[Int]) = items.map { item => item * 2 }
    SOLUTION
      def doubled(items: List[Int]) = items.map(item => item * 2)
    DIFFERENT
  end

  def test_keeps_braces_around_one_expression
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def add(left: Int, right: Int) = left + right
    SOLUTION
      def add(left: Int, right: Int) = { left + right }
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = (left + right) * 2
    SOLUTION
      val total = left + right * 2
    DIFFERENT
  end
end
