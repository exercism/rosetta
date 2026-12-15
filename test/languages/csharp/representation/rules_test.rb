require "test_helper"

class CSharpRepresentationRulesTest < RosettaTest
  track "csharp"

  def test_keeps_other_type_names_before_members
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      public class Counter
      {
          public int Biggest(int left, int right) => Math.Max(left, right);
      }
    SOLUTION
      public class Counter
      {
          public int Biggest(int left, int right) => Max(left, right);
      }
    DIFFERENT
  end

  def test_treats_dictionary_entries_as_pairs
    assert_same_representation <<~SOLUTION, <<~SAME
      var names = new Dictionary<int, string>
      {
          [1] = "one",
          [count] = "many",
      };
    SOLUTION
      var names = new Dictionary<int, string>
      {
          { 1, "one" },
          { count, "many" },
      };
    SAME
  end

  def test_turns_negated_ternaries_around
    assert_same_representation <<~SOLUTION, <<~SAME
      public static int Sign(bool negative) => !negative ? 1 : -1;
    SOLUTION
      public static int Sign(bool negative) => negative ? -1 : 1;
    SAME
  end

  def test_turns_not_equals_ternaries_around
    assert_same_representation <<~SOLUTION, <<~SAME
      public static int Sign(int input) => input != 0 ? 1 : -1;
    SOLUTION
      public static int Sign(int input) => input == 0 ? -1 : 1;
    SAME
  end

  def test_turns_not_equals_true_into_not
    assert_same_representation <<~SOLUTION, <<~SAME
      public static bool Check(bool enabled) => enabled != true;
    SOLUTION
      public static bool Check(bool enabled) => !enabled;
    SAME
  end
end
