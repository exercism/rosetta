require "test_helper"

class PowershellRepresentationRulesTest < RosettaTest
  track "powershell"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      function Get-Total { $count = ( }
    SOLUTION
  end

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      <#
      .SYNOPSIS
      Adds two numbers.
      #>
      function Add-Numbers($Left, $Right) {
          return $Left + $Right
      }
    SOLUTION
      function Add-Numbers($Left, $Right) {
          return $Left + $Right
      }
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds two numbers
      function Add-Numbers($Left, $Right) {
          return $Left + $Right # the sum
      }
    SOLUTION
      function Add-Numbers($Left, $Right) {
          return $Left + $Right
      }
    SAME
  end

  def test_drops_using_assembly
    assert_same_representation <<~SOLUTION, <<~SAME
      using assembly System.Drawing

      function Get-Total { 1 }
    SOLUTION
      function Get-Total { 1 }
    SAME
  end

  def test_drops_using_module
    assert_same_representation <<~SOLUTION, <<~SAME
      using module ./Helpers.psm1

      function Get-Total { 1 }
    SOLUTION
      function Get-Total { 1 }
    SAME
  end

  def test_drops_using_namespace
    assert_same_representation <<~SOLUTION, <<~SAME
      using namespace System.Text

      function New-Builder { [StringBuilder]::new() }
    SOLUTION
      function New-Builder { [StringBuilder]::new() }
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      function Greet($Name) {
          return "Hello, $Name"
      }
    SOLUTION
      function Greet($Name) { return "Hello, $Name" }
    SAME
  end

  def test_ignores_line_continuations
    assert_same_representation <<~SOLUTION, <<~SAME
      Get-Item -Path 'a' `
          -Force
    SOLUTION
      Get-Item -Path 'a' -Force
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      $count = 1; $total = 2
    SOLUTION
      $count = 1
      $total = 2
    SAME
  end

  def test_keeps_array_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      [int[]]$items = 1
    SOLUTION
      [int]$items = 1
    DIFFERENT
  end

  def test_keeps_case_sensitive_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $same = $left -eq 1
    SOLUTION
      $same = $left -ceq 1
    DIFFERENT
  end

  def test_keeps_do_while_apart_from_do_until
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      do { $count++ } while ($count -lt 3)
    SOLUTION
      do { $count++ } until ($count -lt 3)
    DIFFERENT
  end

  def test_keeps_enum_members_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      enum Color { Red; Blue }
      [Color]::Red
    SOLUTION
      enum Color { Red; Blue }
      [Color]::Blue
    DIFFERENT
  end

  def test_keeps_functions_apart_from_filters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function Get-Total { 1 }
    SOLUTION
      filter Get-Total { 1 }
    DIFFERENT
  end

  def test_keeps_if_apart_from_while
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if ($count -gt 0) { $count-- }
    SOLUTION
      while ($count -gt 0) { $count-- }
    DIFFERENT
  end

  def test_keeps_instance_and_static_members_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $result = $item.length
    SOLUTION
      $result = $item::length
    DIFFERENT
  end

  def test_keeps_nested_arrays_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $items = ((1, 2), 3)
    SOLUTION
      $items = (1, 2, 3)
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $result = $left + 1
    SOLUTION
      $result = $left - 1
    DIFFERENT
  end

  def test_keeps_parameters_after_function_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function Get-Total($Items) { 1 }
    SOLUTION
      function Get-Total { 1 }
    DIFFERENT
  end

  def test_keeps_parameters_of_other_commands_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $items | Sort-Object
    SOLUTION
      $items | Sort-Object -Descending
    DIFFERENT
  end

  def test_keeps_single_item_arrays_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $items = ,$count
    SOLUTION
      $items = $count
    DIFFERENT
  end

  def test_keeps_switch_values_apart_from_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Get-Item -Force:$false
    SOLUTION
      Get-Item -Force $false
    DIFFERENT
  end
end
