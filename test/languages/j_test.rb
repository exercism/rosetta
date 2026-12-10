require "test_helper"

# The fixtures are a tacit verb with comments, a direct definition with names
# and brackets, and an explicit definition with control structures. The tests
# of each stage are in test/languages/j/.
class JTest < RosettaTest
  extend UpstreamTests

  track "j"

  DEVIATIONS = {}.freeze

  upstream_tests ".ijs", deviations: DEVIATIONS

  def test_comments_and_layout_are_ignored
    commented = <<~IJS
      NB. A year is a leap year if it divides by 4, but not by 100, unless it divides by 400.
      leapYear =: [: -.@-:/ 0 = 4 100 400&| NB. An odd number of these divide y.
    IJS
    assert_same_representation commented, "leapYear=:[: -.@-:/ 0=4 100 400&|\n"
  end

  def test_names_the_solution_defines_are_renamed
    first = "distance =: {{\n  different =. x ~: y\n  +/ different\n}}\n"
    second = "hamming =: {{\n  d =. x ~: y\n  +/ d\n}}\n"
    assert_same_representation first, second
  end

  def test_imports_are_ignored
    assert_same_representation "require 'strings'\nf =: toupper\n", "f =: toupper\n"
    assert_same_representation "load 'helpers.ijs'\nf =: toupper\n", "f =: toupper\n"
  end

  def test_brackets_that_only_group_are_ignored
    assert_same_representation "mean =: (+/ % #)\n", "mean =: +/ % #\n"
  end

  def test_the_words_for_a_definitions_type_are_the_same
    assert_same_representation "f =: monad define\n  y + 1\n)\n", "f =: 3 : 0\n  y + 1\n)\n"
  end

  def test_direct_and_explicit_definitions_with_the_same_body_are_the_same
    assert_same_representation "f =: 3 : 0\n  y + 1\n)\n", "f =: {{ y + 1 }}\n"
    assert_same_representation "f =: dyad define\n  x + y\n)\n", "f =: {{\n  x + y\n}}\n"
  end

  def test_a_text_block_that_is_not_assigned_is_ignored
    assert_same_representation "0 : 0\nCounts the steps.\n)\nf =: +/\n", "f =: +/\n"
    refute_same_representation "t =: 0 : 0\nCounts the steps.\n)\nf =: +/\n", "f =: +/\n"
  end

  def test_things_that_must_stay_apart
    refute_same_representation "f =: +/\n", "f =: */\n"
    refute_same_representation "f =: x - y\n", "f =: y - x\n"
    refute_same_representation "f =: 'One for ' , y\n", "f =: 'Two for ' , y\n"
    refute_same_representation "f =: 4 100 400&|\n", "f =: 4 100 401&|\n"
    refute_same_representation "f =: (+/ % #) y\n", "f =: +/ % # y\n"
    refute_same_representation "f =: 3 : 0\n  x + y\n)\n", "f =: {{ x + y }}\n"
    refute_same_representation "f =: 1\n", "f =. 1\n"
    refute_same_representation "f =: {{ a =: y }}\n", "f =: {{ a =. y }}\n"
  end

  def test_a_test_file_is_ignored
    solution = { "leap.ijs" => "leapYear =: 0 = 4&|\n" }
    tests = { "test.ijs" => "require 'general/unittest'\nload 'leap.ijs'\ntest_1 =: monad define\n  assert 1 -: leapYear 1996\n)\n" }
    with_tests = Rosetta::RepresentSolution.(track, solution.merge(tests))
    assert_equal Rosetta::RepresentSolution.(track, solution).representation, with_tests.representation
  end

  def test_a_solution_that_does_not_parse_gets_no_representation
    assert_parse_error "leapYear =: (0 = 4&|\n"
  end
end
