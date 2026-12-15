require "test_helper"

class KotlinRepresentationNamesTest < RosettaTest
  track "kotlin"

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        val doubled = listOf(1).map { it * 2 }
      SOLUTION
      placeholders: %w[doubled],
      unchanged: %w[listOf map]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        val doubled = listOf(1).map { it * 2 }.sum()
      SOLUTION
      placeholders: %w[doubled],
      unchanged: %w[listOf map sum]
    )
  end

  def test_keeps_unused_names
    assert_names(
      <<~SOLUTION,
        val (_, right) = Pair(1, 2)
      SOLUTION
      placeholders: %w[right],
      unchanged: %w[_ Pair]
    )
  end

  def test_renames_anonymous_function_parameters
    assert_names(
      <<~SOLUTION,
        val double = fun(count: Int) = count * 2
      SOLUTION
      placeholders: %w[double count],
      unchanged: %w[Int]
    )
  end

  def test_renames_classes_and_properties
    assert_names(
      <<~SOLUTION,
        class Counter(val start: Int) {
            var total = 0
        }
      SOLUTION
      placeholders: %w[Counter start total],
      unchanged: %w[Int]
    )
  end

  def test_renames_companion_objects
    assert_names(
      <<~SOLUTION,
        class Counter {
            companion object Factory
        }
      SOLUTION
      placeholders: %w[Counter Factory],
      unchanged: %w[]
    )
  end

  def test_renames_destructured_variables
    assert_names(
      <<~SOLUTION,
        val (left, right) = Pair(1, 2)
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[Pair]
    )
  end

  def test_renames_enum_entries
    assert_names(
      <<~SOLUTION,
        enum class Colour { RED, BLUE }
      SOLUTION
      placeholders: %w[Colour RED BLUE],
      unchanged: %w[]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        fun run() {
            try {
                println(1)
            } catch (problem: Exception) {
                println(problem)
            }
        }
      SOLUTION
      placeholders: %w[run problem],
      unchanged: %w[println Exception]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        fun add(left: Int, right: Int) = left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[Int]
    )
  end

  def test_renames_interfaces
    assert_names(
      <<~SOLUTION,
        interface Shape
      SOLUTION
      placeholders: %w[Shape],
      unchanged: %w[]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        fun run() {
            outer@ while (true) break@outer
        }
      SOLUTION
      placeholders: %w[run outer],
      unchanged: %w[]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        val doubled = listOf(1).map { count -> count * 2 }
      SOLUTION
      placeholders: %w[doubled count],
      unchanged: %w[listOf map]
    )
  end

  def test_renames_local_variables
    assert_names(
      <<~SOLUTION,
        fun run() {
            val total = 1
            println(total)
        }
      SOLUTION
      placeholders: %w[run total],
      unchanged: %w[println]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        fun run(items: List<Int>) {
            for (item in items) println(item)
        }
      SOLUTION
      placeholders: %w[run items item],
      unchanged: %w[println List Int]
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

  def test_renames_setter_parameters
    assert_names(
      <<~SOLUTION,
        var total = 0
            set(amount) { field = amount }
      SOLUTION
      placeholders: %w[total amount],
      unchanged: %w[]
    )
  end

  def test_renames_soft_keywords_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        class Wrapper(val value: Int)
        val total = Wrapper(1).value
      SOLUTION
      placeholders: %w[Wrapper value total],
      unchanged: %w[]
    )
  end

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        typealias Grid = List<List<Int>>
      SOLUTION
      placeholders: %w[Grid],
      unchanged: %w[List Int]
    )
  end

  def test_renames_type_parameters
    assert_names(
      <<~SOLUTION,
        class Box<Item>(val content: Item)
      SOLUTION
      placeholders: %w[Box Item content],
      unchanged: %w[]
    )
  end
end
