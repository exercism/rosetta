require "test_helper"

class ArturoRepresentationNamesTest < RosettaTest
  track "arturo"

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        total: 0
        total: total + 1
      SOLUTION
      placeholders: %w[total],
      unchanged: []
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        double: function [number][
            number * 2
        ]
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[function]
    )
  end

  def test_renames_typed_parameters
    assert_names(
      <<~SOLUTION,
        double: function [number :integer][
            number * 2
        ]
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[integer]
    )
  end

  def test_renames_destructured_variables
    assert_names(
      <<~SOLUTION,
        [left right]: @[1 2]
        left + right
      SOLUTION
      placeholders: %w[left right],
      unchanged: []
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        loop pairs [left right][print left + right]
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[loop pairs print]
    )
  end

  def test_renames_map_variables
    assert_names(
      <<~SOLUTION,
        map items [item] -> item * 2
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[map items]
    )
  end

  def test_renames_literal_words
    assert_names(
      <<~SOLUTION,
        loop items 'item [print item]
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[loop items print]
    )
  end

  def test_renames_literal_words_before_an_arrow
    assert_names(
      <<~SOLUTION,
        select items 'item -> odd? item
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[select items odd?]
    )
  end

  def test_renames_fold_variables
    assert_names(
      <<~SOLUTION,
        fold.with:'index items [total item][total + item * index]
      SOLUTION
      placeholders: %w[index total item],
      unchanged: %w[fold items]
    )
  end

  def test_renames_defined_types
    assert_names(
      <<~SOLUTION,
        define :robot []
        bot: to :robot []
      SOLUTION
      placeholders: %w[robot bot],
      unchanged: %w[define to]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        shout: function [text][upper text]
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[upper]
    )
  end

  def test_keeps_library_types
    assert_names(
      <<~SOLUTION,
        text: to :string count
      SOLUTION
      placeholders: %w[text],
      unchanged: %w[string to]
    )
  end

  def test_keeps_words_after_an_arrow
    assert_names(
      <<~SOLUTION,
        map items => [first second] [print]
      SOLUTION
      placeholders: [],
      unchanged: %w[first second]
    )
  end

  def test_keeps_words_before_a_literal_word
    assert_names(
      <<~SOLUTION,
        loop [first second] 'item [print item]
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[first second]
    )
  end

  def test_keeps_words_in_a_condition
    assert_names(
      <<~SOLUTION,
        if ready [print] [exit]
      SOLUTION
      placeholders: [],
      unchanged: %w[ready print exit]
    )
  end
end
