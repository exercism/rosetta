require "test_helper"

class PowershellRepresentationNamesTest < RosettaTest
  track "powershell"

  def test_ignores_braces_around_variable_names
    assert_same_representation <<~SOLUTION, <<~SAME
      $total = ${count} + 1
    SOLUTION
      $total = $count + 1
    SAME
  end

  def test_ignores_case_of_members_from_outside
    assert_same_representation <<~SOLUTION, <<~SAME
      $name.Length
    SOLUTION
      $name.length
    SAME
  end

  def test_ignores_case_of_names
    assert_same_representation <<~SOLUTION, <<~SAME
      function Test-Leap([int]$Year) { return $Year % 4 -eq 0 }
      Test-Leap -Year 2000
    SOLUTION
      function Test-Leap([int]$Year) { return $YEAR % 4 -eq 0 }
      TEST-LEAP -year 2000
    SAME
  end

  def test_ignores_case_of_types
    assert_same_representation <<~SOLUTION, <<~SAME
      [int]$count = 1
    SOLUTION
      [INT]$count = 1
    SAME
  end

  def test_keeps_bare_words_apart_from_variables
    assert_names(
      <<~SOLUTION,
        $count = 1
        Write-Host count
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[write-host count]
    )
  end

  def test_keeps_hash_keys_apart_from_variables
    assert_names(
      <<~SOLUTION,
        $count = 1
        $person = @{ count = $count }
      SOLUTION
      placeholders: %w[count person],
      unchanged: %w[count]
    )
  end

  def test_keeps_library_commands
    assert_names(
      <<~SOLUTION,
        Write-Host 'hi'
      SOLUTION
      placeholders: %w[],
      unchanged: %w[write-host]
    )
  end

  def test_keeps_library_methods
    assert_names(
      <<~SOLUTION,
        $name.ToUpper()
      SOLUTION
      placeholders: %w[],
      unchanged: %w[name toupper]
    )
  end

  def test_keeps_library_types
    assert_names(
      <<~SOLUTION,
        [Math]::Abs($count)
      SOLUTION
      placeholders: %w[],
      unchanged: %w[math abs]
    )
  end

  def test_keeps_scoped_and_plain_variables_apart
    assert_names(
      <<~SOLUTION,
        $global:count = 1
        $count = 2
      SOLUTION
      placeholders: %w[count count],
      unchanged: %w[global]
    )
  end

  def test_renames_assigned_variables
    assert_names(
      <<~SOLUTION,
        $count = 0
        $count += 1
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_class_methods
    assert_names(
      <<~SOLUTION,
        class Shape {
            [int] Area() { return 1 }
        }
        [Shape]::new().Area()
      SOLUTION
      placeholders: %w[shape area],
      unchanged: %w[new]
    )
  end

  def test_renames_class_properties
    assert_names(
      <<~SOLUTION,
        class Shape {
            [int]$Sides
        }
        $count = [Shape]::new().Sides
      SOLUTION
      placeholders: %w[shape sides count],
      unchanged: %w[new]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Shape { }
        $item = [Shape]::new()
      SOLUTION
      placeholders: %w[shape item],
      unchanged: %w[new]
    )
  end

  def test_renames_command_parameters_with_the_parameters_they_pass
    assert_names(
      <<~SOLUTION,
        function Test-Leap([int]$Year) { return $Year % 4 -eq 0 }
        Test-Leap -Year 2000
      SOLUTION
      placeholders: %w[test-leap year],
      unchanged: %w[]
    )
  end

  def test_renames_enums_and_members
    assert_names(
      <<~SOLUTION,
        enum Color { Red; Blue }
        [Color]::Red
      SOLUTION
      placeholders: %w[color red blue],
      unchanged: %w[]
    )
  end

  def test_renames_functions_and_commands_that_call_them
    assert_names(
      <<~SOLUTION,
        function Get-Total($Items) { $Items.Count }
        Get-Total 1, 2
      SOLUTION
      placeholders: %w[get-total items],
      unchanged: %w[count]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        foreach ($item in $items) { Write-Host $item }
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[items write-host]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        function Test-Leap([int]$Year) { return $Year % 4 -eq 0 }
      SOLUTION
      placeholders: %w[test-leap year],
      unchanged: %w[]
    )
  end

  def test_renames_parameters_in_param_blocks
    assert_names(
      <<~SOLUTION,
        function Test-Leap {
            param([int]$Year)
            return $Year % 4 -eq 0
        }
      SOLUTION
      placeholders: %w[test-leap year],
      unchanged: %w[]
    )
  end

  def test_renames_splatted_variables
    assert_names(
      <<~SOLUTION,
        $options = @{ Path = 'a' }
        Get-Item @options
      SOLUTION
      placeholders: %w[options],
      unchanged: %w[get-item Path]
    )
  end

  def test_keeps_the_scope_of_renamed_variables
    assert_names(
      <<~SOLUTION,
        $global:total = 1
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[global]
    )
  end

  def test_keeps_variables_in_different_scopes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $global:total = 1
    SOLUTION
      $script:total = 1
    DIFFERENT
  end

  def test_ignores_names_of_variables_in_the_same_scope
    assert_same_representation <<~SOLUTION, <<~SAME
      $global:total = 1
    SOLUTION
      $global:sum = 1
    SAME
  end

  def test_keeps_environment_variables_that_are_only_read
    assert_names(
      <<~SOLUTION,
        $home = 1
        $path = $env:HOME
      SOLUTION
      placeholders: %w[home path],
      unchanged: %w[env:home]
    )
  end
end
