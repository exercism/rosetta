require "test_helper"

class RakuRepresentationRulesTest < RosettaTest
  track "raku"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      sub f($value) { $value
    SOLUTION
  end

  def test_drops_comments_in_the_middle_of_a_line
    assert_same_representation <<~SOLUTION, <<~SAME
      sub add($count) { $count #`(one) + 1 }
    SOLUTION
      sub add($count) { $count + 1 }
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds one
      sub add($count) { $count + 1 } # The sum
    SOLUTION
      sub add($count) { $count + 1 }
    SAME
  end

  def test_drops_declarator_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      #| Adds one
      sub add($count) { $count + 1 }
    SOLUTION
      sub add($count) { $count + 1 }
    SAME
  end

  def test_drops_pod_blocks
    assert_same_representation <<~SOLUTION, <<~SAME
      sub add($count) { $count + 1 }

      =begin pod
      Adds one.
      =end pod
    SOLUTION
      sub add($count) { $count + 1 }
    SAME
  end

  def test_ignores_brackets_around_conditions
    assert_same_representation <<~SOLUTION, <<~SAME
      if ($ready) { say 1 }
    SOLUTION
      if $ready { say 1 }
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      my $total = ($left + $right) + 1;
    SOLUTION
      my $total = $left + $right + 1;
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      sub add($left, $right) {
          $left + $right
      }
    SOLUTION
      sub add($left,$right)   {


      $left+$right }
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      sub show() { say 1; }
    SOLUTION
      sub show() { say 1 }
    SAME
  end

  def test_keeps_sigils_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      sub f(@items) { @items[0] }
    SOLUTION
      sub f($items) { $items[0] }
    DIFFERENT
  end

  def test_keeps_subs_apart_from_variables
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $count = count(1);
    SOLUTION
      my $count = total(1);
    DIFFERENT
  end
end
