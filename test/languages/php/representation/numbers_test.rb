require "test_helper"

class PHPRepresentationNumbersTest < RosettaTest
  track "php"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $limit = 0b11;
    SOLUTION
      <?php
      $limit = 3;
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $limit = 1_000;
    SOLUTION
      <?php
      $limit = 1000;
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $ratio = 1e3;
    SOLUTION
      <?php
      $ratio = 1000.0;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $limit = 0x1F;
    SOLUTION
      <?php
      $limit = 31;
    SAME
  end

  def test_ignores_octal_numbers_with_a_letter
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $limit = 0o17;
    SOLUTION
      <?php
      $limit = 15;
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $limit = 017;
    SOLUTION
      <?php
      $limit = 15;
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      <?php
      $ratio = 1.50;
    SOLUTION
      <?php
      $ratio = 1.5;
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      $count = 1;
    SOLUTION
      <?php
      $count = 1.0;
    DIFFERENT
  end
end
