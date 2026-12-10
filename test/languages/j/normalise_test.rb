require_relative "stage_helper"

# Tests J's representation Normalise stage, which removes text blocks used as
# comments, and the brackets that make no difference to what J runs.
class JNormaliseTest < Minitest::Test
  include JStages

  def test_unwraps_brackets_around_one_item
    assert_same "x =: f (2) y\n", "x =: f 2 y\n"
    assert_same "x =: ('you') , y\n", "x =: 'you' , y\n"
    assert_same "x =: ((a)) + 1\n", "x =: a + 1\n"
    assert_same "x =: ({{ y + 1 }}) 2\n", "x =: {{ y + 1 }} 2\n"
    assert_same "x =: ((a b)) c\n", "x =: (a b) c\n"
  end

  def test_keeps_brackets_around_several_items
    refute_same "x =: a (b c) d\n", "x =: a b c d\n"
    refute_same "x =: (a + b) * c\n", "x =: a + b * c\n"
    refute_same "x =: (+/ % #) y\n", "x =: +/ % # y\n"
  end

  def test_unwraps_brackets_around_a_whole_sentence
    assert_same "x =: (1 2 3)\n", "x =: 1 2 3\n"
    assert_same "mean =: (+/ % #)\n", "mean =: +/ % #\n"
    assert_same "f =: {{ if. (y = 1) do. (y) end. }}\n", "f =: {{ if. y = 1 do. y end. }}\n"
  end

  def test_keeps_brackets_that_change_what_j_runs
    refute_same "(x) =: 1\n", "x =: 1\n"
    refute_same "k =: (a =. 1) + a\n", "k =: a =. 1 + a\n"
    refute_same "x =: 13!:8 (55)\n", "x =: 13!:8 55\n"
  end

  def test_drops_a_text_block_that_is_not_assigned
    assert_same "0 : 0\nCounts the steps.\n)\nf =: +/\n", "f =: +/\n"
    assert_same "noun define\nCounts the steps.\n)\nf =: +/\n", "f =: +/\n"
    refute_same "t =: 0 : 0\nCounts the steps.\n)\nf =: +/\n", "f =: +/\n"
  end

  private
  def tree(source) = write(normalise(source))
  def assert_same(first, second) = assert_equal(tree(first), tree(second))
  def refute_same(first, second) = refute_equal(tree(first), tree(second))
end
