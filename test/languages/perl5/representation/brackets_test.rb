require "test_helper"

class Perl5RepresentationBracketsTest < RosettaTest
  track "perl5"

  def test_ignores_brackets_after_a_method_call
    assert_same_representation <<~SOLUTION, <<~SAME
      $counter->name();
    SOLUTION
      $counter->name;
    SAME
  end

  def test_ignores_brackets_around_a_return_value
    assert_same_representation <<~SOLUTION, <<~SAME
      return (1);
    SOLUTION
      return 1;
    SAME
  end

  def test_ignores_brackets_around_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      print("hi");
      my $text = join(', ', @items);
    SOLUTION
      print "hi";
      my $text = join ', ', @items;
    SAME
  end

  def test_ignores_brackets_inside_a_list
    assert_same_representation <<~SOLUTION, <<~SAME
      my @items = (1, (2));
    SOLUTION
      my @items = (1, 2);
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      my $total = ($left * $right) + $count;
    SOLUTION
      my $total = $left * $right + $count;
    SAME
  end

  def test_keeps_brackets_of_a_list_assignment
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my ($first) = @items;
    SOLUTION
      my $first = @items;
    DIFFERENT
  end

  def test_keeps_brackets_of_a_repeated_list
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my @zeros = (0) x 5;
    SOLUTION
      my @zeros = 0 x 5;
    DIFFERENT
  end

  def test_keeps_brackets_of_an_assignment_to_a_list
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ($first) = @items;
    SOLUTION
      $first = @items;
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $total = ($left + $right) * $count;
    SOLUTION
      my $total = $left + $right * $count;
    DIFFERENT
  end
end
