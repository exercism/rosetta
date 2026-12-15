require "test_helper"

class CobolRepresentationNamesTest < RosettaTest
  track "cobol"

  def test_renames_condition_names
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 9.
           88 WS-ONE VALUE 1.
       PROCEDURE DIVISION.
           SET WS-ONE TO TRUE.
      SOLUTION
      placeholders: %w[counter ws-count ws-one],
      unchanged: %w[]
    )
  end

  def test_renames_constants
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 MAX-SIZE CONSTANT 10.
       PROCEDURE DIVISION.
           DISPLAY MAX-SIZE.
      SOLUTION
      placeholders: %w[counter max-size],
      unchanged: %w[]
    )
  end

  def test_renames_data_items
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNT PIC 99.
       PROCEDURE DIVISION.
           MOVE 1 TO WS-COUNT.
      SOLUTION
      placeholders: %w[counter ws-count],
      unchanged: %w[]
    )
  end

  def test_renames_files
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT IN-FILE ASSIGN TO 'in.txt'.
       DATA DIVISION.
       FILE SECTION.
       FD IN-FILE.
       01 IN-LINE PIC X.
       PROCEDURE DIVISION.
           DISPLAY 1.
      SOLUTION
      placeholders: %w[counter in-file in-line],
      unchanged: %w[]
    )
  end

  def test_renames_group_items
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-ITEM.
           05 WS-COUNT PIC 99.
       PROCEDURE DIVISION.
           MOVE 1 TO WS-COUNT.
      SOLUTION
      placeholders: %w[counter ws-item ws-count],
      unchanged: %w[]
    )
  end

  def test_renames_index_names
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-TABLE.
           05 WS-ITEM PIC 9 OCCURS 3 TIMES INDEXED BY ITEM-INDEX.
       PROCEDURE DIVISION.
           SET ITEM-INDEX TO 1.
      SOLUTION
      placeholders: %w[counter ws-table ws-item item-index],
      unchanged: %w[]
    )
  end

  def test_renames_paragraphs
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
       MAIN.
           PERFORM ADD-ONE.
       ADD-ONE.
           ADD 1 TO WS-COUNT.
      SOLUTION
      placeholders: %w[counter main add-one],
      unchanged: %w[]
    )
  end

  def test_renames_procedure_parameters
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION USING WS-COUNT.
           MOVE 1 TO WS-COUNT.
      SOLUTION
      placeholders: %w[counter ws-count],
      unchanged: %w[]
    )
  end

  def test_renames_programs
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           DISPLAY 1.
      SOLUTION
      placeholders: %w[counter],
      unchanged: %w[]
    )
  end

  def test_renames_sections
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
       MAIN SECTION.
           DISPLAY 1.
      SOLUTION
      placeholders: %w[counter main],
      unchanged: %w[]
    )
  end

  def test_keeps_filler
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 FILLER PIC X.
       PROCEDURE DIVISION.
           DISPLAY 1.
      SOLUTION
      placeholders: %w[counter],
      unchanged: %w[FILLER]
    )
  end

  def test_keeps_function_names
    assert_names(
      <<-'SOLUTION',
       PROGRAM-ID. COUNTER.
       PROCEDURE DIVISION.
           MOVE FUNCTION UPPER-CASE(WS-NAME) TO WS-NAME.
      SOLUTION
      placeholders: %w[counter],
      unchanged: %w[upper-case]
    )
  end
end
