require "test_helper"

class TclRepresentationNamesTest < RosettaTest
  track "tcl"

  def test_keeps_args_after_other_parameters
    assert_names(
      <<~SOLUTION,
        proc join {first args} {
            return [list $first $args]
        }
      SOLUTION
      placeholders: %w[join first],
      unchanged: %w[args list]
    )
  end

  def test_keeps_args_apart_from_other_names
    assert_names(
      <<~SOLUTION,
        proc total args {
            return $args
        }
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[args]
    )
  end

  def test_keeps_global_variables_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      puts $::count
    SOLUTION
      puts $count
    DIFFERENT
  end

  def test_keeps_global_variables_with_different_names_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      puts $::first
    SOLUTION
      puts $::second
    DIFFERENT
  end

  def test_keeps_library_commands
    assert_names(
      <<~SOLUTION,
        puts [string toupper $text]
      SOLUTION
      placeholders: %w[],
      unchanged: %w[puts string toupper text]
    )
  end

  def test_keeps_names_from_global
    assert_names(
      <<~SOLUTION,
        global counter
      SOLUTION
      placeholders: %w[],
      unchanged: %w[global counter]
    )
  end

  def test_keeps_variables_apart_from_words
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      proc show {name} {
          return $name
      }
    SOLUTION
      proc show {name} {
          return name
      }
    DIFFERENT
  end

  def test_keeps_which_variable_is_used
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      proc area {width height} {
          expr {$width * $height}
      }
    SOLUTION
      proc area {width height} {
          expr {$width * $width}
      }
    DIFFERENT
  end

  def test_renames_append_variables
    assert_names(
      <<~SOLUTION,
        append message "!"
      SOLUTION
      placeholders: %w[message],
      unchanged: %w[append]
    )
  end

  def test_renames_array_set_variables
    assert_names(
      <<~SOLUTION,
        array set counts {}
      SOLUTION
      placeholders: %w[counts],
      unchanged: %w[array]
    )
  end

  def test_renames_calls_to_procedures
    assert_names(
      <<~SOLUTION,
        proc double {count} {
            return [expr {$count * 2}]
        }
        double 4
      SOLUTION
      placeholders: %w[double count],
      unchanged: %w[return]
    )
  end

  def test_renames_class_variables
    assert_names(
      <<~SOLUTION,
        oo::class create Shape {
            variable sides
        }
      SOLUTION
      placeholders: %w[Shape sides],
      unchanged: %w[oo::class]
    )
  end

  def test_renames_classes_and_methods
    assert_names(
      <<~SOLUTION,
        oo::class create Shape {
            method area {side} {
                return $side
            }
        }
      SOLUTION
      placeholders: %w[Shape area side],
      unchanged: %w[oo::class]
    )
  end

  def test_renames_constructor_parameters
    assert_names(
      <<~SOLUTION,
        oo::class create Shape {
            constructor {side} {}
        }
      SOLUTION
      placeholders: %w[Shape side],
      unchanged: %w[oo::class]
    )
  end

  def test_renames_dict_for_variables
    assert_names(
      <<~SOLUTION,
        dict for {key value} $counts {
            puts $key
        }
      SOLUTION
      placeholders: %w[key value],
      unchanged: %w[dict]
    )
  end

  def test_renames_dict_incr_variables
    assert_names(
      <<~SOLUTION,
        dict incr counts $word
      SOLUTION
      placeholders: %w[counts],
      unchanged: %w[dict]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        catch {risky} message
      SOLUTION
      placeholders: %w[message],
      unchanged: %w[catch]
    )
  end

  def test_renames_foreach_pair_variables
    assert_names(
      <<~SOLUTION,
        foreach {key value} $pairs {
            puts $key$value
        }
      SOLUTION
      placeholders: %w[key value],
      unchanged: %w[foreach]
    )
  end

  def test_renames_gets_variables
    assert_names(
      <<~SOLUTION,
        gets stdin line
      SOLUTION
      placeholders: %w[line],
      unchanged: %w[gets]
    )
  end

  def test_renames_incr_variables
    assert_names(
      <<~SOLUTION,
        incr count
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[incr]
    )
  end

  def test_renames_lappend_variables
    assert_names(
      <<~SOLUTION,
        lappend results 1
      SOLUTION
      placeholders: %w[results],
      unchanged: %w[lappend]
    )
  end

  def test_renames_lassign_variables
    assert_names(
      <<~SOLUTION,
        lassign $pair first second
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[lassign]
    )
  end

  def test_renames_lmap_variables
    assert_names(
      <<~SOLUTION,
        lmap item $items {
            expr {$item * 2}
        }
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[lmap]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        foreach item $items {
            puts $item
        }
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[foreach]
    )
  end

  def test_renames_my_variable
    assert_names(
      <<~SOLUTION,
        my variable sides
      SOLUTION
      placeholders: %w[sides],
      unchanged: %w[my]
    )
  end

  def test_renames_namespaced_variables
    assert_names(
      <<~SOLUTION,
        set ::total 0
        puts $::total
      SOLUTION
      placeholders: %w[::total],
      unchanged: %w[set]
    )
  end

  def test_renames_namespaces
    assert_names(
      <<~SOLUTION,
        namespace eval counter {}
      SOLUTION
      placeholders: %w[counter],
      unchanged: %w[namespace]
    )
  end

  def test_renames_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        proc greet {{name World}} {
            return $name
        }
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[World]
    )
  end

  def test_renames_procedures_and_parameters
    assert_names(
      <<~SOLUTION,
        proc area {width height} {
            expr {$width * $height}
        }
      SOLUTION
      placeholders: %w[area width height],
      unchanged: %w[expr]
    )
  end

  def test_renames_regexp_variables
    assert_names(
      <<~SOLUTION,
        regexp -nocase {(a)} $text match letter
      SOLUTION
      placeholders: %w[match letter],
      unchanged: %w[regexp]
    )
  end

  def test_renames_regexp_variables_after_start
    assert_names(
      <<~SOLUTION,
        regexp -start 2 -- {a} $text match
      SOLUTION
      placeholders: %w[match],
      unchanged: %w[regexp]
    )
  end

  def test_renames_regsub_variables
    assert_names(
      <<~SOLUTION,
        regsub -all {a} $text b result
      SOLUTION
      placeholders: %w[result],
      unchanged: %w[regsub]
    )
  end

  def test_renames_scan_variables
    assert_names(
      <<~SOLUTION,
        scan $text "%d %d" left right
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[scan]
    )
  end

  def test_renames_set_variables
    assert_names(
      <<~SOLUTION,
        set total 0
        puts $total
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[set]
    )
  end

  def test_renames_try_handler_variables
    assert_names(
      <<~SOLUTION,
        try {
            risky
        } on error {message} {
            puts $message
        }
      SOLUTION
      placeholders: %w[message],
      unchanged: %w[try]
    )
  end

  def test_renames_upvar_variables
    assert_names(
      <<~SOLUTION,
        upvar 1 $name total
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[upvar]
    )
  end

  def test_renames_upvar_variables_without_a_level
    assert_names(
      <<~SOLUTION,
        upvar outer inner
      SOLUTION
      placeholders: %w[inner],
      unchanged: %w[upvar]
    )
  end
end
