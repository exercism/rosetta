require "test_helper"

class BatchSnippetRulesTest < RosettaTest
  track "batch"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @echo off
      echo Hello



      echo Goodbye
    SOLUTION
      @echo off
      echo Hello

      echo Goodbye
    SNIPPET
  end

  def test_keeps_double_colons_in_text
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @echo off
      echo Note:: here
    SOLUTION
      @echo off
      echo Note:: here
    SNIPPET
  end

  def test_keeps_rem_in_text
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @echo off
      echo rem is a comment
    SOLUTION
      @echo off
      echo rem is a comment
    SNIPPET
  end

  def test_removes_double_colon_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @echo off
      :: Greets the user
      echo Hello
    SOLUTION
      @echo off
      echo Hello
    SNIPPET
  end

  def test_removes_rem_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @echo off
      rem Greets the user
      echo Hello
    SOLUTION
      @echo off
      echo Hello
    SNIPPET
  end

  def test_removes_uppercase_rem_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @echo off
      REM Greets the user
      echo Hello
    SOLUTION
      @echo off
      echo Hello
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      @echo off
      echo Hello


    SOLUTION
      @echo off
      echo Hello
    SNIPPET
  end

  def test_removes_comments_and_collapses_blank_lines_in_a_greeting
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @echo off
      REM Greets the user.
      :: The name comes first
      set "name=%~1"



      if not defined name set "name=you"
      echo Note:: One for %name%, one for me.
    SOLUTION
      @echo off
      set "name=%~1"

      if not defined name set "name=you"
      echo Note:: One for %name%, one for me.
    SNIPPET
  end

  def test_trims_blank_lines_and_keeps_rem_in_text_in_a_counter
    assert_snippet <<~SOLUTION, <<~SNIPPET


      @echo off
      rem Counts to three
      set /a count=0
      :: Each pass adds one
      for %%i in (1 2 3) do set /a count+=1
      echo rem is not a comment: %count%


    SOLUTION
      @echo off
      set /a count=0
      for %%i in (1 2 3) do set /a count+=1
      echo rem is not a comment: %count%
    SNIPPET
  end

  def test_removes_comments_around_a_label_in_a_greeting
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @echo off
      :: Says hello
      call :greet
      exit /b

      rem The greeting
      :greet
      echo Hello:: world
    SOLUTION
      @echo off
      call :greet
      exit /b

      :greet
      echo Hello:: world
    SNIPPET
  end
end
