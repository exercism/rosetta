require_relative "stage_helper"

# Tests Batch's GenerateAST stage. cmd.exe runs each assert_same pair in the
# same way, and each refute_same pair differently.
class BatchGenerateASTTest < Minitest::Test
  include BatchStages

  def test_keywords_commands_and_variable_names_ignore_case
    assert_same "SET Name=you\nECHO %NAME%\n", "set name=you\necho %name%\n"
    assert_same "IF NOT DEFINED name GOTO :End\n:END\n", "if not defined name goto :end\n:end\n"
    assert_same "EXIT /B 0\n", "exit /b 0\n"
    assert_same "timeout /T 15\n", "TIMEOUT /t 15\n"
    refute_same "echo Hello\n", "echo hello\n"
    refute_same "set name=You\n", "set name=you\n"
  end

  def test_the_variables_of_loops_keep_their_case
    refute_same "for %%i in (a) do echo %%i\n", "for %%I in (a) do echo %%I\n"
  end

  def test_quotes_around_a_set_make_no_difference
    assert_same "set \"name=you\"\n", "set name=you\n"
    assert_same "set \"name=\"\n", "set name=\n"
    refute_same "set name\n", "set name=\n"
  end

  def test_spaces_in_a_sum_make_no_difference
    assert_same "set /a total = count + 1\n", "set /a \"total=count+1\"\n"
    refute_same "set /a total=count+1\n", "set /a total=count-1\n"
    refute_same "set /a total=(a+b)*c\n", "set /a total=a+b*c\n"
  end

  def test_numbers_in_a_sum_are_their_values
    assert_same "set /a x=0x10\n", "set /a x=16\n"
    assert_same "set /a x=010\n", "set /a x=8\n"
    refute_same "set /a x=10\n", "set /a x=010\n"
  end

  def test_a_double_percent_in_a_sum_is_the_remainder
    assert_same "set /a x=y%%4\n", "set /a x=y %% 4\n"
    refute_same "set /a x=y%%4\n", "set /a x=y/4\n"
  end

  def test_variables_in_text_are_found
    assert_same "echo One for %name%, one for me.\n", "ECHO One for %NAME%, one for me.\n"
    refute_same "echo One for %name%, one for me.\n", "echo One for !name!, one for me.\n"
    refute_same "echo %name:~0,1%\n", "echo %name:~1,1%\n"
  end

  def test_echo_keeps_its_spaces
    refute_same "echo a  b\n", "echo a b\n"
  end

  def test_a_body_in_brackets_is_the_same_as_one_without
    assert_same "if %a%==1 (echo one)\n", "if %a%==1 echo one\n"
    assert_same "if %a%==1 (\n  echo one\n) else (\n  echo two\n)\n", "if %a%==1 (echo one) else echo two\n"
    assert_same "for %%i in (a b) do (echo %%i)\n", "for %%i in (a b) do echo %%i\n"
  end

  def test_not_and_the_kind_of_test_are_kept
    refute_same "if defined name echo yes\n", "if not defined name echo yes\n"
    refute_same "if defined name echo yes\n", "if exist name echo yes\n"
    refute_same "if %a%==1 echo yes\n", "if %a% EQU 1 echo yes\n"
    refute_same "if %a%==b echo yes\n", "if /i %a%==b echo yes\n"
  end

  def test_items_of_a_loop_are_split_at_commas_and_spaces
    assert_same "for /l %%i in (1,1,10) do echo %%i\n", "FOR /L %%i IN (1, 1, 10) DO echo %%i\n"
    refute_same "for /l %%i in (1,1,10) do echo %%i\n", "for /l %%i in (1,1,9) do echo %%i\n"
  end

  def test_the_at_sign_is_kept
    refute_same "@echo off\n", "echo off\n"
    refute_same "@echo Hello\n", "echo Hello\n"
  end

  def test_commands_joined_by_operators_stay_apart
    refute_same "find x a && echo y\n", "find x a || echo y\n"
    refute_same "find x a & echo y\n", "find x a | echo y\n"
  end

  def test_the_order_of_setlocal_options_makes_no_difference
    assert_same "setlocal enableextensions enabledelayedexpansion\n", "SETLOCAL EnableDelayedExpansion EnableExtensions\n"
    refute_same "setlocal\n", "setlocal enabledelayedexpansion\n"
  end

  def test_a_redirection_ignores_spaces
    assert_same "echo a > nul\n", "echo a >NUL\n"
    assert_same "echo a 1>nul\n", "echo a >nul\n"
    refute_same "echo a >nul\n", "echo a 2>nul\n"
  end

  private
  def ast(source) = write(generate_ast(source))

  def assert_same(first, second) = assert_equal(ast(first), ast(second))
  def refute_same(first, second) = refute_equal(ast(first), ast(second))
end
