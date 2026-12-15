require "test_helper"

class RakuRepresentationOrderTest < RosettaTest
  track "raku"

  def test_joins_files_in_any_order
    solution = { "Counter.rakumod" => <<~COUNTER, "Greeter.rakumod" => <<~GREETER }
      unit class Counter;
      method count() { 1 }
    COUNTER
      unit class Greeter;
      method greet($name) { "Hello, " ~ $name }
    GREETER
    same = { "Hello.rakumod" => <<~HELLO, "Number.rakumod" => <<~NUMBER }
      unit class Greeter;
      method greet($name) { "Hello, " ~ $name }
    HELLO
      unit class Counter;
      method count() { 1 }
    NUMBER
    assert_same_representation solution, same
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $total = 2 * ($left + $right);
    SOLUTION
      my $total = 2 * $left + $right;
    DIFFERENT
  end
end
