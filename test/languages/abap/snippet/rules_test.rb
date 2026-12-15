require "test_helper"

class AbapSnippetRulesTest < RosettaTest
  track "abap"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      count = 1.



      total = 2.
    SOLUTION
      count = 1.

      total = 2.
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      result = 'He said "hi"'.
    SOLUTION
      result = 'He said "hi"'.
    SNIPPET
  end

  def test_keeps_multiplication_stars
    assert_snippet <<~SOLUTION, <<~SNIPPET
      clock = clock + minutes * 60.
    SOLUTION
      clock = clock + minutes * 60.
    SNIPPET
  end

  def test_keeps_quotes_in_backtick_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      result = `say "hi"`.
    SOLUTION
      result = `say "hi"`.
    SNIPPET
  end

  def test_keeps_stars_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      IF letter = '*'.
      ENDIF.
    SOLUTION
      IF letter = '*'.
      ENDIF.
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      count = count + 1. " Adds one
    SOLUTION
      count = count + 1.
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      * Adds one
      count = count + 1.
    SOLUTION
      count = count + 1.
    SNIPPET
  end

  def test_removes_comments_after_a_string_holding_the_other_quote
    assert_snippet <<~SOLUTION, <<~SNIPPET
      CLASS zcl_a IMPLEMENTATION.
        METHOD a.
          REPLACE ALL OCCURRENCES OF `'` IN a WITH space. " No quotes
        ENDMETHOD.
      ENDCLASS.
    SOLUTION
        METHOD a.
          REPLACE ALL OCCURRENCES OF `'` IN a WITH space.
        ENDMETHOD.
      ENDCLASS.
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      "! Adds one
      count = count + 1.
    SOLUTION
      count = count + 1.
    SNIPPET
  end

  def test_removes_pragmas_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      DATA count TYPE i. "#EC NEEDED
    SOLUTION
      DATA count TYPE i.
    SNIPPET
  end

  def test_skips_the_class_definition
    assert_snippet <<~SOLUTION, <<~SNIPPET
      CLASS zcl_leap DEFINITION PUBLIC.
        PUBLIC SECTION.
          METHODS leap.
      ENDCLASS.

      CLASS zcl_leap IMPLEMENTATION.
        METHOD run.
          count = 1.
        ENDMETHOD.
      ENDCLASS.
    SOLUTION
        METHOD run.
          count = 1.
        ENDMETHOD.
      ENDCLASS.
    SNIPPET
  end

  def test_skips_the_first_line_of_the_implementation
    assert_snippet <<~SOLUTION, <<~SNIPPET
      CLASS zcl_leap IMPLEMENTATION.
        METHOD run.
          count = 1.
        ENDMETHOD.
      ENDCLASS.
    SOLUTION
        METHOD run.
          count = 1.
        ENDMETHOD.
      ENDCLASS.
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET

      count = 1.

    SOLUTION
      count = 1.
    SNIPPET
  end

  def test_leap_with_docs_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      *"* Leap years
      CLASS zcl_leap DEFINITION PUBLIC FINAL CREATE PUBLIC.
        PUBLIC SECTION.
          "! Says if a year is a leap year.
          METHODS leap
            IMPORTING year          TYPE i
            RETURNING VALUE(result) TYPE abap_bool.
      ENDCLASS.



      CLASS zcl_leap IMPLEMENTATION.
        METHOD leap.
          " Every fourth year, except centuries
          result = xsdbool( year MOD 4 = 0 AND ( year MOD 100 <> 0 OR year MOD 400 = 0 ) ). " the rule
        ENDMETHOD.
      ENDCLASS.
    SOLUTION
        METHOD leap.
          result = xsdbool( year MOD 4 = 0 AND ( year MOD 100 <> 0 OR year MOD 400 = 0 ) ).
        ENDMETHOD.
      ENDCLASS.
    SNIPPET
  end

  def test_clock_with_docs_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      CLASS zcl_clock DEFINITION PUBLIC.
        PUBLIC SECTION.
          METHODS add IMPORTING minutes TYPE i.
        PRIVATE SECTION.
          DATA clock TYPE i.
      ENDCLASS.

      CLASS zcl_clock IMPLEMENTATION.
        METHOD add.
      * Wrap around at midnight
          clock = ( clock + minutes * 60 ) MOD 86400. "#EC NEEDED



          IF clock < 0.
            clock = clock + 86400. " a day
          ENDIF.
          WRITE '* done "ok"'.
        ENDMETHOD.
      ENDCLASS.
    SOLUTION
        METHOD add.
          clock = ( clock + minutes * 60 ) MOD 86400.

          IF clock < 0.
            clock = clock + 86400.
          ENDIF.
          WRITE '* done "ok"'.
        ENDMETHOD.
      ENDCLASS.
    SNIPPET
  end
end
