require "test_helper"

class BatchRepresentationRulesTest < RosettaTest
  track "batch"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      if %count% %% 2 EQU 0 (
        echo even
      )
    SOLUTION
  end

  def test_drops_double_colon_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      @echo off
      :: Greets the user
      echo Hello
    SOLUTION
      @echo off
      echo Hello
    SAME
  end

  def test_drops_rem_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      @echo off
      REM Greets the user
      echo Hello
    SOLUTION
      @echo off
      echo Hello
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      @echo off
      if not defined name (
          set "name=you"
      )
      echo One for %name%, one for me.
    SOLUTION
      @echo off
      if not defined name set "name=you"
      echo One for %name%, one for me.
    SAME
  end

  def test_ignores_order_of_setlocal_options
    assert_same_representation <<~SOLUTION, <<~SAME
      setlocal enableextensions enabledelayedexpansion
    SOLUTION
      SETLOCAL EnableDelayedExpansion EnableExtensions
    SAME
  end

  def test_ignores_quotes_around_empty_set
    assert_same_representation <<~SOLUTION, <<~SAME
      set "name="
    SOLUTION
      set name=
    SAME
  end

  def test_ignores_quotes_around_set
    assert_same_representation <<~SOLUTION, <<~SAME
      set "name=you"
    SOLUTION
      set name=you
    SAME
  end

  def test_ignores_quotes_in_sums
    assert_same_representation <<~SOLUTION, <<~SAME
      set /a "total=count+1"
    SOLUTION
      set /a total=count+1
    SAME
  end

  def test_ignores_spaces_around_remainders
    assert_same_representation <<~SOLUTION, <<~SAME
      set /a rest=count%%4
    SOLUTION
      set /a rest=count %% 4
    SAME
  end

  def test_ignores_spaces_in_for_ranges
    assert_same_representation <<~SOLUTION, <<~SAME
      for /l %%i in (1,1,10) do echo %%i
    SOLUTION
      FOR /L %%i IN (1, 1, 10) DO echo %%i
    SAME
  end

  def test_ignores_spaces_in_redirections
    assert_same_representation <<~SOLUTION, <<~SAME
      echo Hello > nul
    SOLUTION
      echo Hello >nul
    SAME
  end

  def test_ignores_spaces_in_sums
    assert_same_representation <<~SOLUTION, <<~SAME
      set /a total = count + 1
    SOLUTION
      set /a total=count+1
    SAME
  end

  def test_ignores_the_1_in_redirections
    assert_same_representation <<~SOLUTION, <<~SAME
      echo Hello >nul
    SOLUTION
      echo Hello 1>nul
    SAME
  end

  def test_keeps_and_apart_from_or
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      find text input.txt && echo yes
    SOLUTION
      find text input.txt || echo yes
    DIFFERENT
  end

  def test_keeps_case_insensitive_comparisons_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if %name%==you echo yes
    SOLUTION
      if /i %name%==you echo yes
    DIFFERENT
  end

  def test_keeps_comparison_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if %count% EQU 1 echo yes
    SOLUTION
      if %count% NEQ 1 echo yes
    DIFFERENT
  end

  def test_keeps_defined_apart_from_exist
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if defined name echo yes
    SOLUTION
      if exist name echo yes
    DIFFERENT
  end

  def test_keeps_equals_signs_apart_from_equ
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if %count%==1 echo yes
    SOLUTION
      if %count% EQU 1 echo yes
    DIFFERENT
  end

  def test_keeps_error_redirections_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo Hello >nul
    SOLUTION
      echo Hello 2>nul
    DIFFERENT
  end

  def test_keeps_for_ranges_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for /l %%i in (1,1,10) do echo %%i
    SOLUTION
      for /l %%i in (1,1,9) do echo %%i
    DIFFERENT
  end

  def test_keeps_joining_apart_from_piping
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      find text input.txt & echo yes
    SOLUTION
      find text input.txt | echo yes
    DIFFERENT
  end

  def test_keeps_not_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if defined name echo yes
    SOLUTION
      if not defined name echo yes
    DIFFERENT
  end

  def test_keeps_quiet_commands_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      @echo off
    SOLUTION
      echo off
    DIFFERENT
  end

  def test_keeps_quiet_echo_text_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      @echo Hello
    SOLUTION
      echo Hello
    DIFFERENT
  end

  def test_keeps_remainders_apart_from_division
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      set /a rest=count%%4
    SOLUTION
      set /a rest=count/4
    DIFFERENT
  end

  def test_keeps_set_without_value_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      set name
    SOLUTION
      set name=
    DIFFERENT
  end

  def test_keeps_setlocal_options_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      setlocal
    SOLUTION
      setlocal enabledelayedexpansion
    DIFFERENT
  end

  def test_keeps_spaces_in_echo
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo Hello  there
    SOLUTION
      echo Hello there
    DIFFERENT
  end

  def test_keeps_substrings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo %name:~0,1%
    SOLUTION
      echo %name:~1,1%
    DIFFERENT
  end

  def test_keeps_sum_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      set /a total=count+1
    SOLUTION
      set /a total=count-1
    DIFFERENT
  end

  def test_keeps_text_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo One for you
    SOLUTION
      echo Two for you
    DIFFERENT
  end
end
