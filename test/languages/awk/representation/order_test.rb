require "test_helper"

class AwkRepresentationOrderTest < RosettaTest
  track "awk"

  def test_keeps_the_order_of_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function first() { return 1 }
      function second() { return 2 }
    SOLUTION
      function second() { return 2 }
      function first() { return 1 }
    DIFFERENT
  end

  def test_keeps_the_order_of_rules
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      BEGIN { x = 1 }
      END { print x }
    SOLUTION
      END { print x }
      BEGIN { x = 1 }
    DIFFERENT
  end
end
