require "test_helper"

class DRepresentationConstructsTest < RosettaTest
  track "d"

  def test_keeps_calls_apart_from_properties
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto size = items.length();
    SOLUTION
      auto size = items.length;
    DIFFERENT
  end

  def test_keeps_final_switch_apart_from_switch
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run(int count) { final switch (count) { case 1: break; } }
    SOLUTION
      void run(int count) { switch (count) { case 1: break; } }
    DIFFERENT
  end

  def test_keeps_foreach_apart_from_foreach_reverse
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run(int[] items, int count) { foreach (item; items) count++; }
    SOLUTION
      void run(int[] items, int count) { foreach_reverse (item; items) count++; }
    DIFFERENT
  end

  def test_keeps_function_literals_apart_from_delegates
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto twice = function int(int value) => value * 2;
    SOLUTION
      auto twice = delegate int(int value) => value * 2;
    DIFFERENT
  end

  def test_keeps_lists_apart_from_single_values
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int[] scores;
    SOLUTION
      int scores;
    DIFFERENT
  end

  def test_keeps_not_apart_from_minus
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto result = !count;
    SOLUTION
      auto result = -count;
    DIFFERENT
  end

  def test_keeps_several_template_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto number = text.to!(int, string);
    SOLUTION
      auto number = text.to!int;
    DIFFERENT
  end

  def test_keeps_static_if_apart_from_if
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run(int count) { static if (count) {} }
    SOLUTION
      void run(int count) { if (count) {} }
    DIFFERENT
  end

  def test_keeps_static_variables_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      static int count;
    SOLUTION
      int count;
    DIFFERENT
  end

  def test_keeps_template_constraints_apart_from_defaults
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run(Item : int)() {}
    SOLUTION
      void run(Item = int)() {}
    DIFFERENT
  end

  def test_keeps_the_parts_of_a_for_in_place
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run(int count) { for (;; count++) {} }
    SOLUTION
      void run(int count) { for (count++;;) {} }
    DIFFERENT
  end

  def test_keeps_typed_parameters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto twice = (int value) => value * 2;
    SOLUTION
      auto twice = (value) => value * 2;
    DIFFERENT
  end
end
