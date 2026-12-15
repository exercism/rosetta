require "test_helper"

class AwkRepresentationShellScriptsTest < RosettaTest
  track "awk"

  def test_ignores_a_shell_script_beside_an_awk_file
    solution = { "run.sh" => <<~RUN, "solution.awk" => <<~SOLUTION }
      awk -f solution.awk
    RUN
      { print $1 }
    SOLUTION
    same = { "solution.awk" => <<~SOLUTION }
      { print $1 }
    SOLUTION
    assert_same_representation solution, same
  end

  def test_keeps_the_layout_of_an_awk_program_in_a_shell_script
    solution = { "basics.sh" => <<~BASICS }
      awk '{ print $1 }' ./passwd
    BASICS
    different = { "basics.sh" => <<~BASICS }
      awk '{print $1}' ./passwd
    BASICS
    refute_same_representation solution, different
  end

  def test_renames_variables_of_a_shell_script
    solution = { "basics.sh" => <<~BASICS }
      name=$1
      echo "$name"
    BASICS
    same = { "basics.sh" => <<~BASICS }
      user=$1
      echo "$user"
    BASICS
    assert_same_representation solution, same
  end

  def test_treats_a_shell_script_as_bash
    solution = { "basics.sh" => <<~BASICS }
      #!/bin/sh
      # Task 1
      name=$1
      awk '{ print $1 }' ./passwd
    BASICS
    same = { "basics.sh" => <<~BASICS }
      name=$1
      awk '{ print $1 }' ./passwd
    BASICS
    assert_same_representation solution, same
  end
end
