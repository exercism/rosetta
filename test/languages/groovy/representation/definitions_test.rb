require "test_helper"

class GroovyRepresentationDefinitionsTest < RosettaTest
  track "groovy"

  def test_ignores_def_after_static
    assert_same_representation <<~SOLUTION, <<~SAME
      class Palette {
          static def colors = ["black", "brown"]
      }
    SOLUTION
      class Palette {
          static colors = ["black", "brown"]
      }
    SAME
  end

  def test_ignores_def_and_var
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = 1
    SOLUTION
      var total = 1
    SAME
  end

  def test_ignores_def_on_methods
    assert_same_representation <<~SOLUTION, <<~SAME
      class Palette {
          static def mix() { 1 }
      }
    SOLUTION
      class Palette {
          static mix() { 1 }
      }
    SAME
  end

  def test_ignores_def_on_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      def double(def count) { count * 2 }
    SOLUTION
      def double(count) { count * 2 }
    SAME
  end

  def test_keeps_array_dimensions_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int[] grid
    SOLUTION
      int[][] grid
    DIFFERENT
  end

  def test_keeps_assignments_apart_from_declarations
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def run() {
          total = 1
      }
    SOLUTION
      def run() {
          def total = 1
      }
    DIFFERENT
  end

  def test_keeps_def_apart_from_typed_declarations
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total = 1
    SOLUTION
      int total = 1
    DIFFERENT
  end

  def test_keeps_names_in_declarations_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int first, second = 1
    SOLUTION
      int first = second, third
    DIFFERENT
  end
end
