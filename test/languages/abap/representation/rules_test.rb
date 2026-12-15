require "test_helper"

class AbapRepresentationRulesTest < RosettaTest
  track "abap"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      CLASS c IMPLEMENTATION.
        METHOD m.
          r = ( .
    SOLUTION
  end

  def test_drops_comments_after_code
    assert_same_representation <<~SOLUTION, <<~SAME
      count = count + 1. " Adds one
    SOLUTION
      count = count + 1.
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      * Adds one
      count = count + 1.
    SOLUTION
      count = count + 1.
    SAME
  end

  def test_drops_consecutive_comment_lines
    assert_same_representation <<~SOLUTION, <<~SAME
      * Adds one
      * to the count
      count = count + 1.
    SOLUTION
      count = count + 1.
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      "! Adds one
      count = count + 1.
    SOLUTION
      count = count + 1.
    SAME
  end

  def test_drops_pragma_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      DATA count TYPE i. "#EC NEEDED
    SOLUTION
      DATA count TYPE i.
    SAME
  end

  def test_ignores_a_chain_of_one
    assert_same_representation <<~SOLUTION, <<~SAME
      DATA: left TYPE i.
    SOLUTION
      DATA left TYPE i.
    SAME
  end

  def test_ignores_brackets_around_whole_expressions
    assert_same_representation <<~SOLUTION, <<~SAME
      total = ( left + right ).
    SOLUTION
      total = left + right.
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total = ( left + right ) * ( count ).
    SOLUTION
      total = ( left + right ) * count.
    SAME
  end

  def test_ignores_case_of_comparison_words
    assert_same_representation <<~SOLUTION, <<~SAME
      IF left eq right.
      ENDIF.
    SOLUTION
      IF left = right.
      ENDIF.
    SAME
  end

  def test_ignores_case_of_field_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      FIELD-SYMBOLS <Line> TYPE i.
    SOLUTION
      FIELD-SYMBOLS <line> TYPE i.
    SAME
  end

  def test_ignores_case_of_keywords
    assert_same_representation <<~SOLUTION, <<~SAME
      IF count > 1.
        total = 1.
      ENDIF.
    SOLUTION
      if count > 1.
        total = 1.
      endif.
    SAME
  end

  def test_ignores_case_of_library_names
    assert_same_representation <<~SOLUTION, <<~SAME
      result = REVERSE( text ).
    SOLUTION
      result = reverse( text ).
    SAME
  end

  def test_ignores_case_of_names
    assert_same_representation <<~SOLUTION, <<~SAME
      DATA Count TYPE i.
      count = COUNT + 1.
    SOLUTION
      DATA count TYPE i.
      count = count + 1.
    SAME
  end

  def test_ignores_chained_clear_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      CLEAR: left, right.
    SOLUTION
      CLEAR left.
      CLEAR right.
    SAME
  end

  def test_ignores_chained_data_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      DATA: left TYPE i, right TYPE i.
    SOLUTION
      DATA left TYPE i.
      DATA right TYPE i.
    SAME
  end

  def test_ignores_chained_structure_types
    assert_same_representation <<~SOLUTION, <<~SAME
      TYPES: BEGIN OF ty_pair, key TYPE string, END OF ty_pair.
    SOLUTION
      TYPES BEGIN OF ty_pair.
      TYPES key TYPE string.
      TYPES END OF ty_pair.
    SAME
  end

  def test_ignores_chained_write_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      WRITE: / 'Steps', count.
    SOLUTION
      WRITE / 'Steps'.
      WRITE count.
    SAME
  end

  def test_ignores_eq_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      IF left EQ right.
      ENDIF.
    SOLUTION
      IF left = right.
      ENDIF.
    SAME
  end

  def test_ignores_escapes_in_templates
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = |a\nb|.
    SOLUTION
      text = |a
      b|.
    SAME
  end

  def test_ignores_exclamation_marks_before_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      METHODS leap IMPORTING !year TYPE i.
    SOLUTION
      METHODS leap IMPORTING year TYPE i.
    SAME
  end

  def test_ignores_exporting_in_a_call
    assert_same_representation <<~SOLUTION, <<~SAME
      total = check( EXPORTING year = year ).
    SOLUTION
      total = check( year = year ).
    SAME
  end

  def test_ignores_ge_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      IF left GE right.
      ENDIF.
    SOLUTION
      IF left >= right.
      ENDIF.
    SAME
  end

  def test_ignores_gt_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      IF left GT right.
      ENDIF.
    SOLUTION
      IF left > right.
      ENDIF.
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      total = abs(   count ). other = 2.
    SOLUTION
      total = abs( count ).
      other = 2.
    SAME
  end

  def test_ignores_le_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      IF left LE right.
      ENDIF.
    SOLUTION
      IF left <= right.
      ENDIF.
    SAME
  end

  def test_ignores_leading_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 007.
    SOLUTION
      count = 7.
    SAME
  end

  def test_ignores_lt_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      IF left LT right.
      ENDIF.
    SOLUTION
      IF left < right.
      ENDIF.
    SAME
  end

  def test_ignores_ne_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      IF left NE right.
      ENDIF.
    SOLUTION
      IF left <> right.
      ENDIF.
    SAME
  end

  def test_keeps_a_chain_apart_from_its_first_statement
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      DATA: left TYPE i, right TYPE i.
    SOLUTION
      DATA left TYPE i.
    DIFFERENT
  end

  def test_keeps_a_slash_in_write
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      WRITE / count.
    SOLUTION
      WRITE count.
    DIFFERENT
  end

  def test_keeps_adding_and_subtracting_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count += 1.
    SOLUTION
      count -= 1.
    DIFFERENT
  end

  def test_keeps_and_apart_from_or
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      IF left = 1 AND right = 2.
      ENDIF.
    SOLUTION
      IF left = 1 OR right = 2.
      ENDIF.
    DIFFERENT
  end

  def test_keeps_assignment_apart_from_casting
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = value.
    SOLUTION
      total ?= value.
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = ( left + right ) * count.
    SOLUTION
      total = left + right * count.
    DIFFERENT
  end

  def test_keeps_case_of_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = 'abc'.
    SOLUTION
      text = 'ABC'.
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      result = 'a " b * c'.
    SOLUTION
      result = 'a'.
    DIFFERENT
  end

  def test_keeps_components_apart_from_attributes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = pair-key.
    SOLUTION
      total = pair->key.
    DIFFERENT
  end

  def test_keeps_data_apart_from_constants
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      DATA count TYPE i.
    SOLUTION
      CONSTANTS count TYPE i VALUE 0.
    DIFFERENT
  end

  def test_keeps_field_symbols_apart_from_variables
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = <line>.
    SOLUTION
      total = line.
    DIFFERENT
  end

  def test_keeps_importing_apart_from_exporting
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      METHODS leap IMPORTING year TYPE i.
    SOLUTION
      METHODS leap EXPORTING year TYPE i.
    DIFFERENT
  end

  def test_keeps_into_apart_from_reference_into
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      LOOP AT items INTO DATA(item).
      ENDLOOP.
    SOLUTION
      LOOP AT items REFERENCE INTO DATA(item).
      ENDLOOP.
    DIFFERENT
  end

  def test_keeps_less_than_apart_from_less_or_equal
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      IF left LT right.
      ENDIF.
    SOLUTION
      IF left LE right.
      ENDIF.
    DIFFERENT
  end

  def test_keeps_library_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = to_upper( word ).
    SOLUTION
      text = to_lower( word ).
    DIFFERENT
  end

  def test_keeps_negative_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count = -1.
    SOLUTION
      count = 1.
    DIFFERENT
  end

  def test_keeps_pass_by_value_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      METHODS leap IMPORTING VALUE(year) TYPE i.
    SOLUTION
      METHODS leap IMPORTING year TYPE i.
    DIFFERENT
  end

  def test_keeps_plus_and_minus_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = 1 + 2.
    SOLUTION
      total = 1 - 2.
    DIFFERENT
  end

  def test_keeps_static_and_instance_access_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = pair=>key.
    SOLUTION
      total = pair->key.
    DIFFERENT
  end

  def test_keeps_template_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text = |a\nb|.
    SOLUTION
      text = |a\tb|.
    DIFFERENT
  end

  def test_keeps_templates_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = |abc|.
    SOLUTION
      text = `abc`.
    DIFFERENT
  end

  def test_keeps_text_and_string_literals_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = 'abc'.
    SOLUTION
      text = `abc`.
    DIFFERENT
  end

  def test_keeps_the_text_between_embedded_expressions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = |{ left }{ right }|.
    SOLUTION
      text = |{ left } { right }|.
    DIFFERENT
  end

  def test_keeps_trailing_spaces_in_text_literals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = 'a '.
    SOLUTION
      text = 'a'.
    DIFFERENT
  end
end
