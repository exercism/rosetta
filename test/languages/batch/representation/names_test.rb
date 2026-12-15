require "test_helper"

class BatchRepresentationNamesTest < RosettaTest
  track "batch"

  def test_ignores_case_of_labels
    assert_same_representation <<~SOLUTION, <<~SAME
      goto :end
      :end
    SOLUTION
      GOTO :End
      :END
    SAME
  end

  def test_ignores_case_of_variable_names
    assert_same_representation <<~SOLUTION, <<~SAME
      set name=you
      echo %name%
    SOLUTION
      SET Name=you
      ECHO %NAME%
    SAME
  end

  def test_keeps_goto_eof_apart_from_labels
    assert_names(
      <<~SOLUTION,
        goto :eof
      SOLUTION
      placeholders: %w[],
      unchanged: %w[eof]
    )
  end

  def test_keeps_library_commands
    assert_names(
      <<~SOLUTION,
        findstr text input.txt
      SOLUTION
      placeholders: %w[],
      unchanged: %w[findstr]
    )
  end

  def test_keeps_loop_variables_of_different_case_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for %%i in (a) do for %%I in (b) do echo %%i%%I
    SOLUTION
      for %%i in (a) do for %%I in (b) do echo %%i%%i
    DIFFERENT
  end

  def test_keeps_text_apart_from_variables
    assert_names(
      <<~SOLUTION,
        set count=1
        echo count
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[count]
    )
  end

  def test_keeps_variables_from_outside_apart
    assert_names(
      <<~SOLUTION,
        set /a count=%random%
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[random]
    )
  end

  def test_renames_array_names
    assert_names(
      <<~SOLUTION,
        set sieve[%index%]=1
        echo !sieve[2]!
      SOLUTION
      placeholders: %w[sieve],
      unchanged: %w[index]
    )
  end

  def test_renames_delayed_expansion_variables
    assert_names(
      <<~SOLUTION,
        set count=1
        echo !count!
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[echo]
    )
  end

  def test_renames_every_variable_a_sum_sets
    assert_names(
      <<~SOLUTION,
        set /a "left=1, right=left*2"
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[]
    )
  end

  def test_renames_goto_targets
    assert_names(
      <<~SOLUTION,
        goto :next
        :next
        echo Hello
      SOLUTION
      placeholders: %w[next],
      unchanged: %w[echo]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        call :greet
        exit /b
        :greet
        echo Hello
      SOLUTION
      placeholders: %w[greet],
      unchanged: %w[echo]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for %%i in (a b) do echo %%i
      SOLUTION
      placeholders: %w[i],
      unchanged: %w[echo]
    )
  end

  def test_renames_variables_set_by_set_a
    assert_names(
      <<~SOLUTION,
        set /a year=%~1
        echo %year%
      SOLUTION
      placeholders: %w[year],
      unchanged: %w[echo]
    )
  end

  def test_renames_variables_set_by_set_p
    assert_names(
      <<~SOLUTION,
        set /p year=Year:
        echo %year%
      SOLUTION
      placeholders: %w[year],
      unchanged: %w[echo]
    )
  end

  def test_renames_variables_set_by_set
    assert_names(
      <<~SOLUTION,
        set "name=%~1"
        echo One for %name%, one for me.
      SOLUTION
      placeholders: %w[name],
      unchanged: %w[echo]
    )
  end
end
