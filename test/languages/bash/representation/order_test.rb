require "test_helper"

class BashRepresentationOrderTest < RosettaTest
  track "bash"

  def test_keeps_the_order_of_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      first() { echo 1; }
      second() { echo 2; }
    SOLUTION
      second() { echo 2; }
      first() { echo 1; }
    DIFFERENT
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      name=$1
      echo "$name"
    SOLUTION
      echo "$name"
      name=$1
    DIFFERENT
  end
end
