require "test_helper"

class TclRepresentationNumbersTest < RosettaTest
  track "tcl"

  def test_ignores_a_missing_zero_before_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      expr {$count * .5}
    SOLUTION
      expr {$count * 0.5}
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      expr {$count * 0b101}
    SOLUTION
      expr {$count * 5}
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      expr {$count * 1e3}
    SOLUTION
      expr {$count * 1000.0}
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      expr {$count * 0x10}
    SOLUTION
      expr {$count * 16}
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      expr {$count * 0o17}
    SOLUTION
      expr {$count * 15}
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      expr {$count * 1.50}
    SOLUTION
      expr {$count * 1.5}
    SAME
  end

  def test_keeps_decimals_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      expr {$count / 2}
    SOLUTION
      expr {$count / 2.0}
    DIFFERENT
  end
end
