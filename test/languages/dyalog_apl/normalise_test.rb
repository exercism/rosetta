require_relative "stage_helper"

# Tests Dyalog APL's representation Normalise stage, which removes the
# brackets that make no difference to what APL runs.
class DyalogAplNormaliseTest < Minitest::Test
  include DyalogAplStages

  def test_unwraps_brackets_around_one_item
    assert_same "x←a (2) b\n", "x←a 2 b\n"
    assert_same "x←('you') , y\n", "x←'you' , y\n"
    assert_same "x←((a)) + 1\n", "x←a + 1\n"
    assert_same "x←({⍵+1}) y\n", "x←{⍵+1} y\n"
    assert_same "(x)←1\n", "x←1\n"
  end

  def test_keeps_brackets_around_several_items
    refute_same "x←a (b c) d\n", "x←a b c d\n"
    refute_same "x←(1 2)(3 4)\n", "x←1 2 3 4\n"
    refute_same "x←(a+b)×c\n", "x←a+b×c\n"
    refute_same "F←(+⌿÷≢)\nx←(+⌿÷≢) y\n", "F←(+⌿÷≢)\nx←+⌿÷≢ y\n"
  end

  def test_unwraps_brackets_around_a_whole_expression
    assert_same "x←(1 2 3)\n", "x←1 2 3\n"
    assert_same "F←{(⍵+1)}\n", "F←{⍵+1}\n"
    assert_same "F←{(⍵=0):(1 2)}\n", "F←{⍵=0:1 2}\n"
    assert_same "x←y[(1 2)]\n", "x←y[1 2]\n"
    assert_same "F←{((⍺ ⍵))}\n", "F←{⍺ ⍵}\n"
  end

  def test_keeps_brackets_that_change_what_apl_runs
    refute_same "F←{(x←⍵)}\n", "F←{x←⍵}\n"
    refute_same "(2↑x)←0\n", "2↑x←0\n"
    refute_same "x←(1 2 ⋄)\n", "x←1 2\n"
    refute_same "x←(1 ⋄)\n", "x←1\n"
  end

  private
  def tree(source) = write(normalise(source))
  def assert_same(first, second) = assert_equal(tree(first), tree(second))
  def refute_same(first, second) = refute_equal(tree(first), tree(second))
end
