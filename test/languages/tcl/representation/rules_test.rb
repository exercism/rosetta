require "test_helper"

class TclRepresentationRulesTest < RosettaTest
  track "tcl"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      proc add {left right} {
    SOLUTION
  end

  def test_drops_comments_after_code
    assert_same_representation <<~SOLUTION, <<~SAME
      proc add {left right} {
          expr {$left + $right} ;# The sum
      }
    SOLUTION
      proc add {left right} {
          expr {$left + $right}
      }
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds two numbers
      proc add {left right} {
          # The sum
          expr {$left + $right}
      }
    SOLUTION
      proc add {left right} {
          expr {$left + $right}
      }
    SAME
  end

  def test_drops_namespace_import
    assert_same_representation <<~SOLUTION, <<~SAME
      namespace import ::tcl::mathop::*
      set count 1
    SOLUTION
      set count 1
    SAME
  end

  def test_drops_package_require
    assert_same_representation <<~SOLUTION, <<~SAME
      package require Tcl 8.6
      set count 1
    SOLUTION
      set count 1
    SAME
  end

  def test_ignores_grouping_brackets_in_expressions
    assert_same_representation <<~SOLUTION, <<~SAME
      expr {($left + $right) * 2}
    SOLUTION
      expr {(($left + $right)) * 2}
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      proc add {left right} { expr {$left + $right} }
    SOLUTION
      proc add {left right} {
              expr {$left   +   $right}

      }
    SAME
  end

  def test_ignores_line_continuations
    assert_same_representation <<~'SOLUTION', <<~SAME
      puts a \
          b
    SOLUTION
      puts a b
    SAME
  end

  def test_ignores_semicolons_between_commands
    assert_same_representation <<~SOLUTION, <<~SAME
      set first 1; set second 2
    SOLUTION
      set first 1
      set second 2
    SAME
  end

  def test_ignores_then_after_elseif
    assert_same_representation <<~SOLUTION, <<~SAME
      if {$ready} {puts yes} elseif {$waiting} then {puts wait}
    SOLUTION
      if {$ready} {puts yes} elseif {$waiting} {puts wait}
    SAME
  end

  def test_ignores_then_and_else_words
    assert_same_representation <<~SOLUTION, <<~SAME
      if {$ready} then {puts yes} else {puts no}
    SOLUTION
      if {$ready} {puts yes} {puts no}
    SAME
  end

  def test_keeps_booleans_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      expr {$ready && true}
    SOLUTION
      expr {$ready && false}
    DIFFERENT
  end

  def test_keeps_braced_conditions_apart_from_unbraced
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if {$ready} {puts yes}
    SOLUTION
      if $ready {puts yes}
    DIFFERENT
  end

  def test_keeps_braced_expressions_apart_from_unbraced
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      expr {$left + 1}
    SOLUTION
      expr $left + 1
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      expr {($left + 1) * 2}
    SOLUTION
      expr {$left + 1 * 2}
    DIFFERENT
  end

  def test_keeps_default_values_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      proc greet {name {greeting Hello}} {
          return $greeting
      }
    SOLUTION
      proc greet {name greeting} {
          return $greeting
      }
    DIFFERENT
  end

  def test_keeps_expanded_words_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      list {*}$items
    SOLUTION
      list $items
    DIFFERENT
  end

  def test_keeps_expanded_words_in_place
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      list {*}$first $second
    SOLUTION
      list $first {*}$second
    DIFFERENT
  end

  def test_keeps_namespaced_variables_apart_from_braced_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      puts $a::b
    SOLUTION
      puts ${a}::b
    DIFFERENT
  end

  def test_keeps_negated_booleans_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      expr {!true}
    SOLUTION
      expr {!false}
    DIFFERENT
  end

  def test_keeps_other_package_commands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      set packages [package names]
    SOLUTION
      set packages 1
    DIFFERENT
  end

  def test_keeps_quoted_substitutions_apart_from_braced
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      set text "$name"
    SOLUTION
      set text {$name}
    DIFFERENT
  end

  def test_keeps_scripts_apart_from_words
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      puts {a b}
    SOLUTION
      puts a b
    DIFFERENT
  end

  def test_keeps_semicolons_in_scripts_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      set script {a b}
    SOLUTION
      set script {a; b}
    DIFFERENT
  end
end
