require "test_helper"

class EighthRepresentationNamesTest < RosettaTest
  track "8th"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      46 constant period
      var position
      : double 2 n:* ;
      : dot period double position ! ;
    SOLUTION
      46 constant stop
      var place
      : twice 2 n:* ;
      : full-stop stop twice place ! ;
    SAME
  end

  def test_keeps_library_words
    assert_names(
      <<~SOLUTION,
        : apply ' dup w:exec ;
      SOLUTION
      placeholders: %w[apply],
      unchanged: %w[dup w:exec]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        46 constant period
        : dot period ;
      SOLUTION
      placeholders: %w[period dot],
      unchanged: %w[46]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        var position
        : reset 0 position ! ;
      SOLUTION
      placeholders: %w[position reset],
      unchanged: %w[0 !]
    )
  end

  def test_renames_words_after_a_tick
    assert_names(
      <<~SOLUTION,
        : double 2 n:* ;
        : apply ' double w:exec ;
      SOLUTION
      placeholders: %w[double apply],
      unchanged: %w[n:* w:exec]
    )
  end

  def test_renames_words_defined_with_a_colon
    assert_names(
      <<~SOLUTION,
        : double 2 n:* ;
        : quadruple double double ;
      SOLUTION
      placeholders: %w[double quadruple],
      unchanged: %w[n:*]
    )
  end
end
