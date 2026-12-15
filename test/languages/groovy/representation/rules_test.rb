require "test_helper"

class GroovyRepresentationRulesTest < RosettaTest
  track "groovy"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      def total = (1 +
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      #!/usr/bin/env groovy
      // Adds two numbers
      /* A block */
      /** Groovydoc */
      def total = 1 // trailing
    SOLUTION
      def total = 1
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import java.time.Year
      import java.time.*
      import java.time.Year as Y
      import static java.lang.Math.abs
      import static java.lang.Math.*
      import static java.lang.Math.abs as absolute

      def total = 1
    SOLUTION
      def total = 1
    SAME
  end

  def test_ignores_assert_message_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      assert count > 0, "positive"
    SOLUTION
      assert count > 0 : "positive"
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = (left + right)
    SOLUTION
      def total = left + right
    SAME
  end

  def test_ignores_in_and_colon_in_loops
    assert_same_representation <<~SOLUTION, <<~SAME
      for (item in items) { println item }
    SOLUTION
      for (item : items) { println item }
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = add(1,
                      2)
    SOLUTION
      def total = add(1, 2)
    SAME
  end

  def test_ignores_semicolons_after_enum_constants
    assert_same_representation <<~SOLUTION, <<~SAME
      enum Color { RED, GREEN; }
    SOLUTION
      enum Color { RED, GREEN }
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      def items = [1, 2,]
    SOLUTION
      def items = [1, 2]
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = 1;
    SOLUTION
      def total = 1
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total = (left + right) * 2
    SOLUTION
      def total = left + right * 2
    DIFFERENT
  end

  def test_keeps_for_header_semicolons_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for (;; count++) { run() }
    SOLUTION
      for (count++;;) { run() }
    DIFFERENT
  end

  def test_keeps_map_keys_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def point = [row: 1]
    SOLUTION
      def point = [column: 1]
    DIFFERENT
  end

  def test_keeps_map_keys_in_brackets_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def point = [row: 1]
    SOLUTION
      def point = [(row): 1]
    DIFFERENT
  end

  def test_keeps_package
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      package leap

      def total = 1
    SOLUTION
      def total = 1
    DIFFERENT
  end
end
