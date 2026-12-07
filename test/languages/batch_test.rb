require "test_helper"

class BatchTest < RosettaTest
  track "batch"

  def test_comments_and_layout_are_ignored
    commented = <<~BATCH
      @echo off
      REM Says who gets one.
      set "name=%~1"
      :: The default
      if not defined name (
          set "name=you"
      )
      echo One for %name%, one for me.
    BATCH
    plain = "@echo off\nset name=%~1\nif not defined name set name=you\necho One for %name%, one for me.\n"
    assert_same_representation commented, plain
  end

  def test_names_the_solution_defines_are_renamed_whatever_their_case
    first = "@echo off\nset /a Year=%~1\nset /a r=YEAR %% 4\nif %R% EQU 0 (echo true) else (echo false)\n"
    second = "@echo off\nset /a y=%~1\nset /a rest=y %% 4\nif %rest% EQU 0 (echo true) else (echo false)\n"
    assert_same_representation first, second
  end

  def test_labels_are_renamed
    assert_same_representation "call :Greet\nexit /b\n:Greet\necho hi\n", "call :say\nexit /b\n:SAY\necho hi\n"
  end

  def test_names_from_outside_are_kept
    refute_same_representation "set /a x=%random%\n", "set /a x=%time%\n"
    refute_same_representation "findstr a b\n", "find a b\n"
  end

  def test_things_that_must_stay_apart
    refute_same_representation "set /a x=%~1+1\n", "set /a x=%~1-1\n"
    refute_same_representation "echo One for %name%\n", "echo Two for %name%\n"
    refute_same_representation "if %a% EQU 1 echo y\n", "if %a% NEQ 1 echo y\n"
    refute_same_representation "set x=%a%\n", "set x=!a!\n"
  end

  def test_a_solution_that_does_not_parse_gets_basics_representation
    assert_basic_representation "if %a% %% 2 EQU 0 (\n  echo even\n)\n"
  end
end
