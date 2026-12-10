require_relative "stage_helper"

# Tests J's GenerateAST stage. J runs each assert_same pair in the same way,
# and each refute_same pair differently.
class JGenerateASTTest < Minitest::Test
  include JStages

  def test_comments_and_layout_make_no_difference
    assert_same "NB. Is y a leap year?\nleap =: [: -.@-:/ 0 = 4 100 400&| NB. Yes\n", "leap=:[: -.@-:/ 0=4 100 400&|\n"
    assert_same "Note 'leap'\nA year divides by 4.\n)\nleap =: 0 = 4&|\n", "leap =: 0 = 4&|\n"
    assert_same "#!/usr/bin/ijconsole\nleap =: 0 = 4&|\n", "leap =: 0 = 4&|\n"
    refute_same "leap =: 0 = 4&|\n", "leap =: 0 = 5&|\n"
  end

  def test_each_header_of_an_explicit_definition_is_the_same
    body = "\n  y + 1\n)\n"
    assert_same "f =: 3 : 0#{body}", "f =: verb define#{body}"
    assert_same "f =: 3 : 0#{body}", "f =: monad define#{body}"
    assert_same "f =: 4 : 0\n  x + y\n)\n", "f =: dyad define\n  x + y\n)\n"
    assert_same "f =: 1 : 0\n  u y\n)\n", "f =: adverb define\n  u y\n)\n"
    assert_same "t =: 0 : 0\nsome text\n)\n", "t =: noun define\nsome text\n)\n"
    refute_same "f =: 3 : 0#{body}", "f =: 4 : 0#{body}"
  end

  def test_a_direct_definition_is_the_explicit_definition_j_makes_of_it
    assert_same "f =: 3 : 0\n  y + 1\n)\n", "f =: {{ y + 1 }}\n"
    assert_same "f =: 4 : 0\n  x + y\n)\n", "f =: {{ x + y }}\n"
    assert_same "f =: 1 : 0\n  u y\n)\n", "f =: {{ u y }}\n"
    assert_same "f =: 1 : 0\n  m + y\n)\n", "f =: {{ m + y }}\n"
    assert_same "f =: 2 : 0\n  u v y\n)\n", "f =: {{ u v y }}\n"
    assert_same "f =: 2 : 0\n  n + y\n)\n", "f =: {{ n + y }}\n"
    assert_same "f =: 3 : 0\n  y\n:\n  x\n)\n", "f =: {{\n  y\n:\n  x\n}}\n"
    assert_same "f =: 3 : 0\n  x + y\n)\n", "f =: {{)v x + y }}\n"
    assert_same "f =: 4 : 0\n  y\n)\n", "f =: {{)d y }}\n"
    assert_same "f =: 3 : 0\n  x =. 1\n  y\n)\n", "f =: {{\n  x =. 1\n  y\n}}\n"
    assert_same "f =: 3 : 0\n  {{ x + y }} y\n)\n", "f =: {{ {{ x + y }} y }}\n"
    refute_same "f =: 3 : 0\n  x + y\n)\n", "f =: {{ x + y }}\n"
    refute_same "f =: {{ y\n:\n}}\n", "f =: 3 : 0\n  y\n:\n)\n"
  end

  def test_the_dyadic_body_stays_apart_from_the_monadic_one
    refute_same "f =: 3 : 0\n  y\n:\n  x\n)\n", "f =: 3 : 0\n  y\n  x\n)\n"
    refute_same "f =: 3 : 0\n  y\n:\n)\n", "f =: 3 : 0\n  y\n)\n"
  end

  def test_control_words_that_choose_a_structure_are_kept
    refute_same "f =: {{ while. y do. y end. }}\n", "f =: {{ whilst. y do. y end. }}\n"
    refute_same "f =: {{ select. y case. 1 do. 2 end. }}\n", "f =: {{ select. y case. 1 do. 2 fcase. 1 do. 2 end. }}\n"
    refute_same "f =: {{ if. do. y end. }}\n", "f =: {{ if. y do. end. }}\n"
    refute_same "f =: {{ for. y do. y end. }}\n", "f =: {{ for_i. y do. y end. }}\n"
  end

  def test_strings_are_their_values
    assert_equal "(source_file\n  (expression \"it's\"))", write(generate_ast("'it''s'\n"))
    refute_same "x =: 'a b'\n", "x =: 'ab'\n"
    refute_same "x =: 'a'\n", "x =: a\n"
  end

  def test_nouns_written_as_text_are_their_values
    refute_same "t =: 0 : 0\nsome text\n)\n", "t =: 0 : 0\nother text\n)\n"
    refute_same "t =: {{)nsome text}}\n", "t =: 'some text'\n"
  end

  def test_decimal_numbers_are_their_values
    assert_same "x =: 1.0 2.50 1e2 _3.0\n", "x =: 1 2.5 100 _3\n"
    assert_same "x =: 1e_2\n", "x =: 0.01\n"
    refute_same "x =: 1 2 3\n", "x =: 1 23\n"
    refute_same "x =: _1\n", "x =: 1\n"
    refute_same "x =: 2x\n", "x =: 2\n"
    refute_same "x =: 1r2\n", "x =: 0.5\n"
    refute_same "x =: 1j2\n", "x =: 1 2\n"
  end

  def test_a_list_of_numbers_is_one_word
    assert_equal "(source_file\n  (expression\n    (numbers 4 100 400) | y))", write(generate_ast("4 100 400 | y\n"))
    refute_same "x =: 13!:8 (55)\n", "x =: 13!:8 55\n"
  end

  def test_the_names_in_a_string_on_the_left_of_an_assignment_are_names
    assert_equal "(source_file\n  (assignment\n    (names a b) =.\n    (expression y)))", write(generate_ast("'a b' =. y\n"))
    assert_same "'a b' =. y\n", "' a  b ' =. y\n"
    refute_same "'`f g' =: +`-\n", "'f g' =: +`-\n"
  end

  def test_assignments_stay_global_or_local
    refute_same "f =: {{ a =: y }}\n", "f =: {{ a =. y }}\n"
  end

  private
  def tree(source) = write(generate_ast(source))
  def assert_same(first, second) = assert_equal(tree(first), tree(second))
  def refute_same(first, second) = refute_equal(tree(first), tree(second))
end
