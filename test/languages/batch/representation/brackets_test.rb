require "test_helper"

class BatchRepresentationBracketsTest < RosettaTest
  track "batch"

  def test_ignores_brackets_around_else_bodies
    assert_same_representation <<~SOLUTION, <<~SAME
      if %count%==1 (
        echo one
      ) else (
        echo two
      )
    SOLUTION
      if %count%==1 (echo one) else echo two
    SAME
  end

  def test_ignores_brackets_around_for_bodies
    assert_same_representation <<~SOLUTION, <<~SAME
      for %%i in (a b) do (echo %%i)
    SOLUTION
      for %%i in (a b) do echo %%i
    SAME
  end

  def test_ignores_brackets_around_if_bodies
    assert_same_representation <<~SOLUTION, <<~SAME
      if %count%==1 (echo one)
    SOLUTION
      if %count%==1 echo one
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      set /a total=(left+right)*count
    SOLUTION
      set /a total=left+right*count
    DIFFERENT
  end
end
