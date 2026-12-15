require "test_helper"

class PowershellRepresentationBracketsTest < RosettaTest
  track "powershell"

  def test_drops_nested_grouping_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      return (($year % 4 -eq 0) -and ($year % 100 -ne 0))
    SOLUTION
      return $year % 4 -eq 0 -and ($year % 100 -ne 0)
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      $result = ($left * $right) / $count
    SOLUTION
      $result = $left * $right / $count
    SAME
  end

  def test_ignores_empty_brackets_after_function_names
    assert_same_representation <<~SOLUTION, <<~SAME
      function Get-Total() { 1 }
    SOLUTION
      function Get-Total { 1 }
    SAME
  end

  def test_ignores_grouping_brackets_around_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      Write-Host ($count)
    SOLUTION
      Write-Host $count
    SAME
  end

  def test_keeps_brackets_around_assignments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ($count = 1)
    SOLUTION
      $count = 1
    DIFFERENT
  end

  def test_keeps_brackets_around_commands_in_pipelines
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $text = (Get-Date) | Out-String
    SOLUTION
      $text = Get-Date | Out-String
    DIFFERENT
  end

  def test_keeps_brackets_around_commands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Write-Host (Get-Date)
    SOLUTION
      Write-Host Get-Date
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $result = $left - ($middle - $right)
    SOLUTION
      $result = $left - $middle - $right
    DIFFERENT
  end
end
