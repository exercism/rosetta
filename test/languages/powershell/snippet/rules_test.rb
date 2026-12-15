require "test_helper"

class PowershellSnippetRulesTest < RosettaTest
  track "powershell"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function Get-Name {
          return 'Alice'
      }



      function Get-Age {
          return 30
      }
    SOLUTION
      function Get-Name {
          return 'Alice'
      }

      function Get-Age {
          return 30
      }
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function Get-Title {
          return '# Welcome'
      }
    SOLUTION
      function Get-Title {
          return '# Welcome'
      }
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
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
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function Add-Numbers($Left, $Right) {
          return $Left + $Right # the sum
      }
    SOLUTION
      function Add-Numbers($Left, $Right) {
          return $Left + $Right
      }
    SNIPPET
  end

  def test_removes_comments_between_using_and_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using namespace System.Text
      # Builds text
      function New-Builder {
          return [StringBuilder]::new()
      }
    SOLUTION
      function New-Builder {
          return [StringBuilder]::new()
      }
    SNIPPET
  end

  def test_removes_comments_in_the_middle_of_a_line
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function Add-Numbers($Left, $Right) {
          return $Left <# the left #> + $Right
      }
    SOLUTION
      function Add-Numbers($Left, $Right) {
          return $Left  + $Right
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      function Add-Numbers($Left, $Right) {
          return $Left + $Right
      }
    SOLUTION
      function Add-Numbers($Left, $Right) {
          return $Left + $Right
      }
    SNIPPET
  end

  def test_skips_several_using_statements
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using namespace System.Text
      using namespace System.IO

      function New-Builder {
          return [StringBuilder]::new()
      }
    SOLUTION
      function New-Builder {
          return [StringBuilder]::new()
      }
    SNIPPET
  end

  def test_skips_using_assembly
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using assembly System.Drawing

      function New-Point {
          return [System.Drawing.Point]::new(1, 2)
      }
    SOLUTION
      function New-Point {
          return [System.Drawing.Point]::new(1, 2)
      }
    SNIPPET
  end

  def test_skips_using_module
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using module ./Helpers.psm1

      function Get-Total($Items) {
          return Sum-Items $Items
      }
    SOLUTION
      function Get-Total($Items) {
          return Sum-Items $Items
      }
    SNIPPET
  end

  def test_skips_using_namespace
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using namespace System.Text

      function New-Builder {
          return [StringBuilder]::new()
      }
    SOLUTION
      function New-Builder {
          return [StringBuilder]::new()
      }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      function Get-Name {
          return 'Alice'
      }


    SOLUTION
      function Get-Name {
          return 'Alice'
      }
    SNIPPET
  end

  def test_skips_usings_and_removes_comments_in_a_title_builder
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using namespace System.Text
      using module ./Helpers.psm1

      <#
      .SYNOPSIS
      Builds a title.
      #>
      # Wraps the text in a builder
      function New-Title($Text) {
          $builder = [StringBuilder]::new() # Starts empty
          return $builder.Append("# $Text")
      }



      New-Title 'Welcome'
    SOLUTION
      function New-Title($Text) {
          $builder = [StringBuilder]::new()
          return $builder.Append("# $Text")
      }

      New-Title 'Welcome'
    SNIPPET
  end

  def test_trims_blank_lines_and_keeps_comment_markers_in_a_sum
    assert_snippet <<~SOLUTION, <<~SNIPPET


      # Adds two numbers
      function Add-Numbers($Left, $Right) {
          # The sum
          return $Left + $Right
      }

      # The total
      $total = Add-Numbers 1 2 # One plus two
      Write-Host '# Total'


    SOLUTION
      function Add-Numbers($Left, $Right) {
          return $Left + $Right
      }

      $total = Add-Numbers 1 2
      Write-Host '# Total'
    SNIPPET
  end

  def test_skips_using_assembly_above_a_comment
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using assembly System.Drawing
      # Makes a point
      function New-Point {
          return [System.Drawing.Point]::new(1, 2) # x and y
      }
    SOLUTION
      function New-Point {
          return [System.Drawing.Point]::new(1, 2)
      }
    SNIPPET
  end
end
