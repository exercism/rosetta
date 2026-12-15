require "test_helper"

class BatchRepresentationCaseTest < RosettaTest
  track "batch"

  def test_ignores_case_of_commands_and_switches
    assert_same_representation <<~SOLUTION, <<~SAME
      timeout /t 15
    SOLUTION
      TIMEOUT /T 15
    SAME
  end

  def test_ignores_case_of_exit
    assert_same_representation <<~SOLUTION, <<~SAME
      exit /b 0
    SOLUTION
      EXIT /B 0
    SAME
  end

  def test_ignores_case_of_keywords
    assert_same_representation <<~SOLUTION, <<~SAME
      if not defined name goto :end
      :end
    SOLUTION
      IF NOT DEFINED name GOTO :end
      :end
    SAME
  end

  def test_ignores_case_of_redirection_targets
    assert_same_representation <<~SOLUTION, <<~SAME
      echo Hello >nul
    SOLUTION
      echo Hello >NUL
    SAME
  end

  def test_keeps_case_of_text
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo Hello
    SOLUTION
      echo hello
    DIFFERENT
  end

  def test_keeps_case_of_values
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      set name=You
    SOLUTION
      set name=you
    DIFFERENT
  end
end
