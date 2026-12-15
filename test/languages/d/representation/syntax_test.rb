require "test_helper"

class DRepresentationSyntaxTest < RosettaTest
  track "d"

  def test_ignores_arrow_bodies_in_function_literals
    assert_same_representation <<~SOLUTION, <<~SAME
      auto twice = (int value) => value * 2;
    SOLUTION
      auto twice = (int value) { return value * 2; };
    SAME
  end

  def test_ignores_arrow_bodies_in_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      int twice(int value) => value * 2;
    SOLUTION
      int twice(int value) { return value * 2; }
    SAME
  end

  def test_ignores_brackets_around_a_single_template_argument
    assert_same_representation <<~SOLUTION, <<~SAME
      auto number = text.to!int;
    SOLUTION
      auto number = text.to!(int);
    SAME
  end

  def test_ignores_brackets_around_conditions
    assert_same_representation <<~SOLUTION, <<~SAME
      void run(int count) { if ((count)) count++; }
    SOLUTION
      void run(int count) { if (count) count++; }
    SAME
  end

  def test_ignores_brackets_around_one_parameter
    assert_same_representation <<~SOLUTION, <<~SAME
      auto twice = (value) => value * 2;
    SOLUTION
      auto twice = value => value * 2;
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      bool isLeap(int year) { return (year % 4 == 0) && (year % 100 != 0); }
    SOLUTION
      bool isLeap(int year) { return year % 4 == 0 && year % 100 != 0; }
    SAME
  end

  def test_ignores_semicolons_after_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      int one() { return 1; };
    SOLUTION
      int one() { return 1; }
    SAME
  end

  def test_ignores_trailing_commas_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      auto total = add(1, 2,);
    SOLUTION
      auto total = add(1, 2);
    SAME
  end

  def test_ignores_trailing_commas_in_enums
    assert_same_representation <<~SOLUTION, <<~SAME
      enum Color { red, green, }
    SOLUTION
      enum Color { red, green }
    SAME
  end

  def test_ignores_trailing_commas_in_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      int[] scores = [1, 2,];
    SOLUTION
      int[] scores = [1, 2];
    SAME
  end

  def test_keeps_braces_after_if
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run(int count) { if (count > 0) count++; }
    SOLUTION
      void run(int count) { if (count > 0) { count++; } }
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int total(int left, int right) { return (left + right) * 2; }
    SOLUTION
      int total(int left, int right) { return left + right * 2; }
    DIFFERENT
  end
end
