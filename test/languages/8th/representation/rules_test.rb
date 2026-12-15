require "test_helper"

class EighthRepresentationRulesTest < RosettaTest
  track "8th"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      : double [ 1 2 ;
    SOLUTION
  end

  def test_ignores_a_definition_that_starts_with_semicolon_colon
    assert_same_representation <<~SOLUTION, <<~SAME
      : double 2 n:* ;: twice 2 n:* ;
    SOLUTION
      : double 2 n:* ; : twice 2 n:* ;
    SAME
  end

  def test_ignores_commas_in_arrays
    assert_same_representation <<~SOLUTION, <<~SAME
      : items [1, 2] ;
    SOLUTION
      : items [1 2] ;
    SAME
  end

  def test_ignores_commas_in_maps
    assert_same_representation <<~SOLUTION, <<~SAME
      : person { "age": 36, "size": 2 } ;
    SOLUTION
      : person { "age": 36 "size": 2 } ;
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      : double
        2
        n:* ;
    SOLUTION
      : double 2 n:* ;
    SAME
  end

  def test_keeps_arrays_apart_from_maps
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : items [1 2] ;
    SOLUTION
      : items { "a": 1 } ;
    DIFFERENT
  end

  def test_keeps_branches_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : pick if 1 else 2 then ;
    SOLUTION
      : pick if 2 else 1 then ;
    DIFFERENT
  end

  def test_keeps_if_apart_from_not_if
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : pick if 1 else 2 then ;
    SOLUTION
      : pick !if 1 else 2 then ;
    DIFFERENT
  end

  def test_keeps_the_order_of_words
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : half 2 n:/ ;
    SOLUTION
      : half n:/ 2 ;
    DIFFERENT
  end

  def test_keeps_then_apart_from_semicolon_then
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : pick if 1 ;then 2 then ;
    SOLUTION
      : pick if 1 then 2 then ;
    DIFFERENT
  end

  def test_keeps_words_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : double 2 n:* ;
    SOLUTION
      : double 2 n:+ ;
    DIFFERENT
  end
end
