require "test_helper"

class EighthRepresentationCommentsTest < RosettaTest
  track "8th"

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      : double (* Doubles a number *)
        2 n:* ;
    SOLUTION
      : double 2 n:* ;
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~'SOLUTION', <<~SAME
      \ Doubles a number
      : double 2 n:* ; \ Done
    SOLUTION
      : double 2 n:* ;
    SAME
  end

  def test_drops_double_dash_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      : double -- Doubles a number
        2 n:* ;
    SOLUTION
      : double 2 n:* ;
    SAME
  end

  def test_drops_needs
    assert_same_representation <<~SOLUTION, <<~SAME
      needs types/set
      : double 2 n:* ;
    SOLUTION
      : double 2 n:* ;
    SAME
  end

  def test_drops_sed_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      : double SED: n -- n
        2 n:* ;
    SOLUTION
      : double 2 n:* ;
    SAME
  end

  def test_drops_stack_effect_comments
    assert_same_representation <<~'SOLUTION', <<~SAME
      : double \ n -- n
        2 n:* ;
    SOLUTION
      : double 2 n:* ;
    SAME
  end

  def test_ignores_test_files
    solution = { "leap.8th" => <<~LEAP }
      : leap? dup 4 n:mod 0 n:= ;
    LEAP
    same = { "leap.8th" => <<~LEAP, "test.8th" => <<~TEST }
      : leap? dup 4 n:mod 0 n:= ;
    LEAP
      "leap.8th" f:include
      needs exercism/test
      with: test
      1 tests

      "year divisible by 4"
          ( 1996 leap? )
          true?

      report
    TEST
    assert_same_representation solution, same
  end
end
