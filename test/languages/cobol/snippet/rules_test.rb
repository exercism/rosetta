require "test_helper"

class CobolSnippetRulesTest < RosettaTest
  track "cobol"

  def test_collapses_blank_lines
    assert_snippet <<-'SOLUTION', <<-'SNIPPET'
       PROGRAM-ID. COUNTER.



       PROCEDURE DIVISION.
           DISPLAY 1.
    SOLUTION
       PROGRAM-ID. COUNTER.

       PROCEDURE DIVISION.
           DISPLAY 1.
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<-'SOLUTION', <<-'SNIPPET'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY "*> not a comment".
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY "*> not a comment".
    SNIPPET
  end

  def test_removes_comment_entries
    assert_snippet <<-'SOLUTION', <<-'SNIPPET'
       PROGRAM-ID. COUNTER.
       AUTHOR. Ada.
    SOLUTION
       PROGRAM-ID. COUNTER.
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<-'SOLUTION', <<-'SNIPPET'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD 1 TO WS-COUNT. *> Adds one
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD 1 TO WS-COUNT.
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<-'SOLUTION', <<-'SNIPPET'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
      * Adds one
           ADD 1 TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD 1 TO WS-COUNT.
    SNIPPET
  end

  def test_removes_slash_comment_lines
    assert_snippet <<-'SOLUTION', <<-'SNIPPET'
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
      / Adds one
           ADD 1 TO WS-COUNT.
    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           ADD 1 TO WS-COUNT.
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<-'SOLUTION', <<-'SNIPPET'

       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY 1.

    SOLUTION
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY 1.
    SNIPPET
  end

  def test_leap_with_comments_and_blank_lines
    assert_snippet <<-'SOLUTION', <<-'SNIPPET'
       IDENTIFICATION DIVISION.
       PROGRAM-ID. LEAP.
       AUTHOR. Ada.
      * Says if a year is a leap year.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-YEAR PIC 9(4).
       01 WS-RESULT PIC 9.



       PROCEDURE DIVISION.
       LEAP.
      / Every fourth year
           IF FUNCTION MOD(WS-YEAR, 4) = 0 *> a multiple of four
               MOVE 1 TO WS-RESULT
           ELSE
               MOVE 0 TO WS-RESULT
           END-IF.
           DISPLAY "*> done".
    SOLUTION
       IDENTIFICATION DIVISION.
       PROGRAM-ID. LEAP.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-YEAR PIC 9(4).
       01 WS-RESULT PIC 9.

       PROCEDURE DIVISION.
       LEAP.
           IF FUNCTION MOD(WS-YEAR, 4) = 0
               MOVE 1 TO WS-RESULT
           ELSE
               MOVE 0 TO WS-RESULT
           END-IF.
           DISPLAY "*> done".
    SNIPPET
  end

  def test_counter_with_comments_and_blank_lines
    assert_snippet <<-'SOLUTION', <<-'SNIPPET'

       IDENTIFICATION DIVISION.
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
      * The running total
       01 WS-COUNT PIC 99.
       PROCEDURE DIVISION.
       MAIN.
           MOVE 0 TO WS-COUNT. *> start


      / Add the steps
           ADD 1 TO WS-COUNT.
           DISPLAY WS-COUNT.

    SOLUTION
       IDENTIFICATION DIVISION.
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 99.
       PROCEDURE DIVISION.
       MAIN.
           MOVE 0 TO WS-COUNT.

           ADD 1 TO WS-COUNT.
           DISPLAY WS-COUNT.
    SNIPPET
  end
end
