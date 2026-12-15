require "test_helper"

class RedRepresentationNamesTest < RosettaTest
  track "red"

  def test_renames_set_words
    assert_names(
      <<~SOLUTION,
        total: 0
        print total
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[print]
    )
  end

  def test_renames_words_read_with_a_colon
    assert_names(
      <<~SOLUTION,
        total: 0
        print :total
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[print]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        double: func [n] [n * 2]
        print double 3
      SOLUTION
      placeholders: %w[double n],
      unchanged: %w[func print]
    )
  end

  def test_renames_main
    assert_names(
      <<~SOLUTION,
        main: does [1]
      SOLUTION
      placeholders: %w[main],
      unchanged: %w[does]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        double: func [n] [n * 2]
      SOLUTION
      placeholders: %w[double n],
      unchanged: %w[func]
    )
  end

  def test_renames_locals
    assert_names(
      <<~SOLUTION,
        double: func [n /local result] [result: n * 2]
      SOLUTION
      placeholders: %w[double n result],
      unchanged: %w[local]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        foreach letter "ab" [print letter]
      SOLUTION
      placeholders: %w[letter],
      unchanged: %w[foreach print]
    )
  end

  def test_renames_repeat_variables
    assert_names(
      <<~SOLUTION,
        repeat index 3 [print index]
      SOLUTION
      placeholders: %w[index],
      unchanged: %w[repeat print]
    )
  end

  def test_renames_loop_variables_inside_functions
    assert_names(
      <<~SOLUTION,
        show: does [repeat index 3 [print index]]
      SOLUTION
      placeholders: %w[show index],
      unchanged: %w[does repeat print]
    )
  end

  def test_renames_objects_and_their_fields
    assert_names(
      <<~SOLUTION,
        point: make object! [x: 1]
        print point/x
      SOLUTION
      placeholders: %w[point x],
      unchanged: %w[make object!]
    )
  end

  def test_renames_library_words_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        reverse: does [1]
        main: does [reverse]
      SOLUTION
      placeholders: %w[reverse main],
      unchanged: %w[does]
    )
  end

  def test_keeps_library_words
    assert_names(
      <<~SOLUTION,
        print reverse "ab"
      SOLUTION
      placeholders: [],
      unchanged: %w[print reverse]
    )
  end

  def test_keeps_loop_variables_in_blocks
    assert_names(
      <<~SOLUTION,
        foreach [key value] pairs [print key]
      SOLUTION
      placeholders: [],
      unchanged: %w[foreach key value print]
    )
  end
end
