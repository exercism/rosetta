require "test_helper"

class BatchRepresentationExpansionTest < RosettaTest
  track "batch"

  def test_keeps_immediate_and_delayed_expansion_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      set count=1
      set total=%count%
    SOLUTION
      set count=1
      set total=!count!
    DIFFERENT
  end

  def test_keeps_variables_in_text
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo One for %name%, one for me.
    SOLUTION
      echo One for !name!, one for me.
    DIFFERENT
  end
end
