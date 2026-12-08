require_relative "stage_helper"

# Tests Dyalog APL's GenerateAST stage. Dyalog runs each assert_same pair in
# the same way, and each refute_same pair differently.
class DyalogAplGenerateASTTest < Minitest::Test
  include DyalogAplStages

  def test_comments_and_layout_make_no_difference
    assert_same "Leap←{\n    ⍝ Is ⍵ a leap year?\n    ≠/0=4 100 400|⍵ ⍝ Yes\n}\n", "Leap←{≠/0=4 100 400|⍵}\n"
    assert_same "F←{x←⍵+1 ⋄ x×2}\n", "F ← {\n  x ← ⍵ + 1\n  x × 2\n}\n"
    refute_same "F←{x←⍵+1 ⋄ x×2}\n", "F←{x←⍵+1 ⋄ x×3}\n"
  end

  def test_a_dfn_reads_the_same_with_and_without_its_arguments
    refute_match(/dfn_(statement|assign)/, write(generate_ast("F←{x←⍵ ⋄ x}\n")))
    assert_same "F←{x←⍵ ⋄ x}\n", "F←{x←⍵\nx}\n"
    refute_same "F←{⍺+⍵}\n", "F←{⍵+⍺}\n"
    refute_same "F←{⍺⍺ ⍵}\n", "F←{⍵⍵ ⍵}\n"
    refute_same "F←{⍵=0:0 ⋄ ∇ ⍵-1}\n", "F←{⍵=0:0 ⋄ ⍵-1}\n"
  end

  def test_guards_and_error_guards_are_kept_apart
    refute_same "F←{⍵=0:1 ⋄ 2}\n", "F←{⍵=0::1 ⋄ 2}\n"
    refute_same "F←{⍵=0:1 ⋄ 2}\n", "F←{⍵=0 ⋄ 1 ⋄ 2}\n"
  end

  def test_array_notation_is_kept_apart_from_brackets_that_group
    assert_same "x←(1 2 ⋄ 3 4)\n", "x←(1 2\n3 4)\n"
    assert_same "x←(1 2 ⋄)\n", "x←(\n  1 2\n)\n"
    refute_same "x←(1 2 ⋄)\n", "x←(1 2)\n"
    refute_same "x←(1 2 ⋄ 3 4)\n", "x←[1 2 ⋄ 3 4]\n"
    refute_same "x←(a:1 ⋄ b:2)\n", "x←(1 ⋄ 2)\n"
  end

  def test_strings_are_their_values
    assert_equal "(source_file\n  (statement \"it's\"))", write(generate_ast("'it''s'\n"))
    assert_equal "(source_file\n  (statement \"\"))", write(generate_ast("''\n"))
    refute_same "x←'a b'\n", "x←'ab'\n"
    refute_same "x←'a'\n", "x←a\n"
  end

  def test_numbers_are_their_values
    assert_same "x←1.0 1E3 ¯0.50 1.\n", "x←1 1000 ¯0.5 1\n"
    assert_same "x←1e¯2\n", "x←0.01\n"
    assert_same "x←1j2 3J¯4.0\n", "x←1J2 3J¯4\n"
    refute_same "x←1 2 3\n", "x←1 23\n"
    refute_same "x←¯1\n", "x←1\n"
    refute_same "x←1J2\n", "x←1 2\n"
  end

  def test_primitives_written_in_two_ways_are_the_same
    assert_same "x←a^b\n", "x←a∧b\n"
    assert_same "x←2∣y\n", "x←2|y\n"
    refute_same "x←a∧b\n", "x←a∨b\n"
    refute_same "x←⌈/y\n", "x←⌊/y\n"
  end

  def test_system_names_ignore_case
    assert_same "⎕io←0\n", "⎕IO←0\n"
    assert_same "F←{⎕ucs ⍵}\n", "F←{⎕UCS ⍵}\n"
    refute_same "⎕IO←0\n", "⎕ML←0\n"
    refute_same "⎕←x\n", "⍞←x\n"
  end

  def test_control_words_ignore_case_and_end_is_the_full_word
    assert_same " r←F x\n :IF x\n     r←1\n :ELSE\n     r←2\n :END\n", " r←F x\n :if x\n     r←1\n :else\n     r←2\n :endif\n"
    assert_same " r←F x\n :For i :In x\n     r←i\n :End\n", " r←F x\n :for i :in x\n     r←i\n :EndFor\n"
    refute_same " r←F x\n :For i :In x\n     r←i\n :End\n", " r←F x\n :For i :InEach x\n     r←i\n :End\n"
    refute_same " r←F x\n :While x\n     r←1\n :End\n", " r←F x\n :If x\n     r←1\n :End\n"
  end

  def test_the_header_of_a_traditional_function_keeps_its_brackets_and_locals
    refute_same " r←F x\n r←x\n", " {r}←F x\n r←x\n"
    refute_same " r←a F x\n r←x\n", " r←{a}F x\n r←x\n"
    refute_same " r←a F x\n r←x\n", " r←F x;a\n r←x\n"
    refute_same " r←F(a b)\n r←a\n", " r←F a\n r←a\n"
    assert_same " r←F x;a;b\n r←x\n", " r ← F x ; a ; b\n r←x\n"
  end

  def test_indices_keep_their_semicolons
    refute_same "x←y[1;]\n", "x←y[;1]\n"
    refute_same "x←y[1;2]\n", "x←y[1 2]\n"
    assert_same "x←y[1; 2]\n", "x←y[1;2]\n"
  end

  def test_a_destructuring_assignment_reads_the_same_with_and_without_its_brackets
    assert_same "(a b)←1 2\n", "a b←1 2\n"
    assert_same "((a b))←1 2\n", "a b←1 2\n"
    refute_same "(a (b c))←x\n", "(a b c)←x\n"
    refute_same "(2↑x)←0\n", "2↑x←0\n"
  end

  private
  def tree(source) = write(generate_ast(source))
  def assert_same(first, second) = assert_equal(tree(first), tree(second))
  def refute_same(first, second) = refute_equal(tree(first), tree(second))
end
