require "test_helper"

class AwkRepresentationBracesTest < RosettaTest
  track "awk"

  def test_ignores_braces_around_a_block_in_a_block
    assert_same_representation <<~SOLUTION, <<~SAME
      { x = 1; { y = 2 } }
    SOLUTION
      { x = 1; y = 2 }
    SAME
  end

  def test_ignores_braces_around_an_if_in_an_else
    assert_same_representation <<~SOLUTION, <<~SAME
      { if (a) x = 1; else { if (b) x = 2 } }
    SOLUTION
      { if (a) x = 1; else if (b) x = 2 }
    SAME
  end

  def test_ignores_braces_around_one_statement_in_a_do
    assert_same_representation <<~SOLUTION, <<~SAME
      { do { x-- } while (x > 0) }
    SOLUTION
      { do x--; while (x > 0) }
    SAME
  end

  def test_ignores_braces_around_one_statement_in_a_for
    assert_same_representation <<~SOLUTION, <<~SAME
      { for (i = 0; i < 3; i++) { print i } }
    SOLUTION
      { for (i = 0; i < 3; i++) print i }
    SAME
  end

  def test_ignores_braces_around_one_statement_in_a_while
    assert_same_representation <<~SOLUTION, <<~SAME
      { while (x > 0) { x-- } }
    SOLUTION
      { while (x > 0) x-- }
    SAME
  end

  def test_ignores_braces_around_one_statement_in_an_else
    assert_same_representation <<~SOLUTION, <<~SAME
      { if (x > 0) print x; else { print 0 } }
    SOLUTION
      { if (x > 0) print x; else print 0 }
    SAME
  end

  def test_ignores_braces_around_one_statement_in_an_if
    assert_same_representation <<~SOLUTION, <<~SAME
      { if (x > 0) { print x } }
    SOLUTION
      { if (x > 0) print x }
    SAME
  end

  def test_keeps_braces_around_two_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { if (x > 0) { y = 1; z = 2 } }
    SOLUTION
      { if (x > 0) y = 1; z = 2 }
    DIFFERENT
  end
end
