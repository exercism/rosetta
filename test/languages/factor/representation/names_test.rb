require "test_helper"

class FactorRepresentationNamesTest < RosettaTest
  track "factor"

  def test_renames_words
    assert_names(
      <<~SOLUTION,
        : double ( n -- m ) 2 * ;
        : quadruple ( n -- m ) double double ;
      SOLUTION
      placeholders: %w[double n m quadruple],
      unchanged: []
    )
  end

  def test_renames_inputs
    assert_names(
      <<~SOLUTION,
        : double ( n -- m ) 2 * ;
      SOLUTION
      placeholders: %w[double n m],
      unchanged: []
    )
  end

  def test_renames_outputs
    assert_names(
      <<~SOLUTION,
        : double ( n -- m ) 2 * ;
      SOLUTION
      placeholders: %w[double n m],
      unchanged: []
    )
  end

  def test_renames_locals
    assert_names(
      <<~SOLUTION,
        :: add-one ( n -- m ) n 1 + ;
      SOLUTION
      placeholders: %w[add-one n m],
      unchanged: []
    )
  end

  def test_renames_bound_names
    assert_names(
      <<~SOLUTION,
        :: add-one ( n -- m ) n 1 + :> total total ;
      SOLUTION
      placeholders: %w[add-one n m total],
      unchanged: []
    )
  end

  def test_keeps_library_words
    assert_names(
      <<~SOLUTION,
        : size ( s -- n ) length ;
      SOLUTION
      placeholders: %w[size s n],
      unchanged: %w[length]
    )
  end

  def test_keeps_words_in_quotations
    assert_names(
      <<~SOLUTION,
        : halve ( n -- m ) [ 2 / ] call ;
      SOLUTION
      placeholders: %w[halve n m],
      unchanged: %w[call]
    )
  end

  def test_keeps_the_names_of_declared_constants
    assert_names(
      <<~SOLUTION,
        CONSTANT: limit 10
        : cap ( -- n ) limit ;
      SOLUTION
      placeholders: %w[cap n],
      unchanged: %w[limit]
    )
  end

  def test_keeps_the_names_of_tuples
    assert_names(
      <<~SOLUTION,
        TUPLE: point x y ;
      SOLUTION
      placeholders: [],
      unchanged: %w[point x y]
    )
  end

  def test_keeps_the_vocabulary_name
    assert_names(
      <<~SOLUTION,
        IN: leap
        : double ( n -- m ) 2 * ;
      SOLUTION
      placeholders: %w[double n m],
      unchanged: %w[leap]
    )
  end

  def test_renames_a_word_that_shares_the_name_of_a_stack_effect
    assert_names(
      <<~SOLUTION,
        : answer ( -- ? ) ? ;
      SOLUTION
      placeholders: %w[answer ?],
      unchanged: []
    )
  end
end
