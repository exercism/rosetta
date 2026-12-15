require "test_helper"

class CobolRepresentationRulesTest < RosettaTest
  track "cobol"

  def test_code_that_does_not_parse
    assert_parse_error <<-'SOLUTION'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE.
    SOLUTION
  end

  def test_drops_comment_entries
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       AUTHOR. Ada.
       INSTALLATION. Home.
       DATE-WRITTEN. 2024-01-01.
       DATE-COMPILED. 2024-01-01.
       SECURITY. None.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SAME
  end

  def test_drops_comments_after_code
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD 1 TO WS-COUNT. *> Adds one
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD 1 TO WS-COUNT.
    SAME
  end

  def test_drops_comments
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
      * Adds one
           ADD 1 TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD 1 TO WS-COUNT.
    SAME
  end

  def test_drops_slash_comment_lines
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
      / Adds one
           ADD 1 TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD 1 TO WS-COUNT.
    SAME
  end

  def test_drops_the_repository_paragraph
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       REPOSITORY. FUNCTION ALL INTRINSIC.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       ENVIRONMENT DIVISION.
       CONFIGURATION SECTION.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SAME
  end

  def test_ignores_a_space_before_function_brackets
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY FUNCTION TRIM (WS-NAME).
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY FUNCTION TRIM(WS-NAME).
    SAME
  end

  def test_ignores_case_of_keywords
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           move 1 to ws-count.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 1 TO WS-COUNT.
    SAME
  end

  def test_ignores_case_of_names
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 ws-count PIC 9.
       PROCEDURE DIVISION.
           MOVE 1 TO Ws-Count.
    SOLUTION
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 9.
       PROCEDURE DIVISION.
           MOVE 1 TO WS-COUNT.
    SAME
  end

  def test_ignores_case_of_pictures
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NAME PIC x(3).
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NAME PIC X(3).
       PROCEDURE DIVISION.
           DISPLAY 1.
    SAME
  end

  def test_ignores_commas_between_words
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 0 TO WS-COUNT, WS-TOTAL.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 0 TO WS-COUNT WS-TOTAL.
    SAME
  end

  def test_ignores_doubled_quotes
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY 'it''s'.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY "it's".
    SAME
  end

  def test_ignores_equal_in_compute
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           COMPUTE WS-COUNT EQUAL 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           COMPUTE WS-COUNT = 1.
    SAME
  end

  def test_ignores_equals_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT EQUALS 1 DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT = 1 DISPLAY 1.
    SAME
  end

  def test_ignores_full_stops_in_the_data_division
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 99.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 99
       PROCEDURE DIVISION.
           DISPLAY 1.
    SAME
  end

  def test_ignores_high_values_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE HIGH-VALUES TO WS-NAME.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE HIGH-VALUE TO WS-NAME.
    SAME
  end

  def test_ignores_is_before_numeric
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT IS NUMERIC DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT NUMERIC DISPLAY 1.
    SAME
  end

  def test_ignores_is_equal_to_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT IS EQUAL TO 1 DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT = 1 DISPLAY 1.
    SAME
  end

  def test_ignores_is_greater_than_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT IS GREATER THAN 1 DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT > 1 DISPLAY 1.
    SAME
  end

  def test_ignores_leading_zeros_in_level_numbers
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 99.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       1 WS-COUNT PIC 99.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SAME
  end

  def test_ignores_leading_zeros
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 007 TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 7 TO WS-COUNT.
    SAME
  end

  def test_ignores_line_breaks
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD 1
               TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD 1 TO WS-COUNT.
    SAME
  end

  def test_ignores_low_values_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE LOW-VALUES TO WS-NAME.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE LOW-VALUE TO WS-NAME.
    SAME
  end

  def test_ignores_not_equal_to_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT NOT EQUAL TO 1 DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT <> 1 DISPLAY 1.
    SAME
  end

  def test_ignores_not_equals_sign
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT NOT = 1 DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT <> 1 DISPLAY 1.
    SAME
  end

  def test_ignores_not_less_than_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT NOT LESS THAN 1 DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT >= 1 DISPLAY 1.
    SAME
  end

  def test_ignores_picture_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PICTURE IS 99.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 99.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SAME
  end

  def test_ignores_plus_signs
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE +5 TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 5 TO WS-COUNT.
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY 'hello'.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY "hello".
    SAME
  end

  def test_ignores_quotes_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE QUOTES TO WS-NAME.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE QUOTE TO WS-NAME.
    SAME
  end

  def test_ignores_repeated_picture_symbols
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 9999.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 9(4).
       PROCEDURE DIVISION.
           DISPLAY 1.
    SAME
  end

  def test_ignores_semicolons_between_words
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 0 TO WS-COUNT; WS-TOTAL.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 0 TO WS-COUNT WS-TOTAL.
    SAME
  end

  def test_ignores_sequence_numbers
    assert_same_representation <<~SOLUTION, <<-'SAME'
      000100 PROGRAM-ID. COUNTER.
      000200 PROCEDURE DIVISION.
      000300     DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SAME
  end

  def test_ignores_spaces_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE SPACES TO WS-NAME.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE SPACE TO WS-NAME.
    SAME
  end

  def test_ignores_split_picture_runs
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NAME PIC X(2)X.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NAME PIC XXX.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SAME
  end

  def test_ignores_text_after_column_72
    assert_same_representation <<~SOLUTION, <<~SAME
      000100 PROGRAM-ID. COUNTER.                                             COUNTER1
      000200 PROCEDURE DIVISION.                                              COUNTER2
      000300     DISPLAY 1.                                                   COUNTER3
    SOLUTION
      000100 PROGRAM-ID. COUNTER.
      000200 PROCEDURE DIVISION.
      000300     DISPLAY 1.
    SAME
  end

  def test_ignores_the_identification_division_header
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       IDENTIFICATION DIVISION.
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SAME
  end

  def test_ignores_then_after_a_condition
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT > 1 THEN DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT > 1 DISPLAY 1.
    SAME
  end

  def test_ignores_through_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           PERFORM FIRST-STEP THROUGH LAST-STEP.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           PERFORM FIRST-STEP THRU LAST-STEP.
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 1.50 TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 1.5 TO WS-COUNT.
    SAME
  end

  def test_ignores_usage_is
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 99 USAGE IS COMP.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 99 COMP.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SAME
  end

  def test_ignores_zeroes_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE ZEROES TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE ZERO TO WS-COUNT.
    SAME
  end

  def test_ignores_zeros_wording
    assert_same_representation <<-'SOLUTION', <<-'SAME'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE ZEROS TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE ZERO TO WS-COUNT.
    SAME
  end

  def test_keeps_a_full_stop_after_if
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT > 1 DISPLAY 1.
           DISPLAY 2.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT > 1 DISPLAY 1
           DISPLAY 2.
    DIFFERENT
  end

  def test_keeps_brackets_in_arithmetic
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           COMPUTE WS-COUNT = (WS-COUNT + 1) * 2.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           COMPUTE WS-COUNT = WS-COUNT + 1 * 2.
    DIFFERENT
  end

  def test_keeps_brackets_in_conditions
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF (WS-A OR WS-B) AND WS-C DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-A OR WS-B AND WS-C DISPLAY 1.
    DIFFERENT
  end

  def test_keeps_case_of_strings
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY "a".
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY "A".
    DIFFERENT
  end

  def test_keeps_characters_apart_from_all
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           INSPECT WS-NAME TALLYING WS-COUNT FOR CHARACTERS.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           INSPECT WS-NAME TALLYING WS-COUNT FOR ALL WS-LETTER.
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY "*> not a comment".
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY "".
    DIFFERENT
  end

  def test_keeps_decimals_apart_from_integers
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 1 TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE 1.0 TO WS-COUNT.
    DIFFERENT
  end

  def test_keeps_greater_apart_from_less_than
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT > 1 DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT < 1 DISPLAY 1.
    DIFFERENT
  end

  def test_keeps_greater_than_apart_from_greater_or_equal
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT > 1 DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT >= 1 DISPLAY 1.
    DIFFERENT
  end

  def test_keeps_into_apart_from_by
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DIVIDE WS-COUNT INTO WS-TOTAL GIVING WS-RESULT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DIVIDE WS-COUNT BY WS-TOTAL GIVING WS-RESULT.
    DIFFERENT
  end

  def test_keeps_leading_apart_from_trailing
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY FUNCTION TRIM(WS-NAME LEADING).
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY FUNCTION TRIM(WS-NAME TRAILING).
    DIFFERENT
  end

  def test_keeps_length_of
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE LENGTH OF WS-NAME TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE WS-NAME TO WS-COUNT.
    DIFFERENT
  end

  def test_keeps_not_greater_than_apart
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT NOT > 1 DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           IF WS-COUNT > 1 DISPLAY 1.
    DIFFERENT
  end

  def test_keeps_picture_lengths_apart
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 9(3).
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 9(4).
       PROCEDURE DIVISION.
           DISPLAY 1.
    DIFFERENT
  end

  def test_keeps_text_and_letter_pictures_apart
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NAME PIC X.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NAME PIC A.
       PROCEDURE DIVISION.
           DISPLAY 1.
    DIFFERENT
  end

  def test_keeps_text_and_number_pictures_apart
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NAME PIC X(3).
       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NAME PIC 9(3).
       PROCEDURE DIVISION.
           DISPLAY 1.
    DIFFERENT
  end

  def test_keeps_times_apart_from_until
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           PERFORM WS-COUNT TIMES DISPLAY 1 END-PERFORM.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           PERFORM UNTIL WS-COUNT DISPLAY 1 END-PERFORM.
    DIFFERENT
  end

  def test_keeps_to_apart_from_giving
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD WS-COUNT TO WS-TOTAL.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD WS-COUNT GIVING WS-TOTAL.
    DIFFERENT
  end

  def test_keeps_trim_apart_from_reverse
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE FUNCTION TRIM(WS-NAME) TO WS-NAME.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE FUNCTION REVERSE(WS-NAME) TO WS-NAME.
    DIFFERENT
  end

  def test_keeps_true_apart_from_false
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           SET WS-FLAG TO TRUE.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           SET WS-FLAG TO FALSE.
    DIFFERENT
  end
end
