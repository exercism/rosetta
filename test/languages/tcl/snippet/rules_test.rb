require "test_helper"

class TclSnippetRulesTest < RosettaTest
  track "tcl"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      proc tag {} {
          return "# not a comment"
      }
    SOLUTION
      proc tag {} {
          return "# not a comment"
      }
    SNIPPET
  end

  def test_keeps_packages_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      set count 1
      package require Tcl 8.6
    SOLUTION
      set count 1
      package require Tcl 8.6
    SNIPPET
  end

  def test_removes_comments_inside_procedures
    assert_snippet <<~SOLUTION, <<~SNIPPET
      proc add {left right} {
          # The sum
          expr {$left + $right}
      }
    SOLUTION
      proc add {left right} {
          expr {$left + $right}
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      proc add {left right} {
          expr {$left + $right}
      }
    SOLUTION
      proc add {left right} {
          expr {$left + $right}
      }
    SNIPPET
  end

  def test_skips_packages
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package require Tcl 8.6

      proc add {left right} {
          expr {$left + $right}
      }
    SOLUTION
      proc add {left right} {
          expr {$left + $right}
      }
    SNIPPET
  end

  def test_skips_several_packages
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package require Tcl 8.6
      package require struct::list

      proc add {left right} {
          expr {$left + $right}
      }
    SOLUTION
      proc add {left right} {
          expr {$left + $right}
      }
    SNIPPET
  end

  def test_skips_packages_and_removes_comments_in_a_sum
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env tclsh
      package require Tcl 8.6
      package require struct::list

      # Sums two numbers.
      proc add {left right} {
          # The sum
          expr {$left + $right}
      }

      puts [add 1 2]
    SOLUTION
      proc add {left right} {
          expr {$left + $right}
      }

      puts [add 1 2]
    SNIPPET
  end

  def test_keeps_comment_markers_and_a_late_package_in_a_tag
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Tags the text.
      proc tag {text} {
          # Not a comment inside the string
          return "# $text"
      }

      set count 1
      package require Tcl 8.6
    SOLUTION
      proc tag {text} {
          return "# $text"
      }

      set count 1
      package require Tcl 8.6
    SNIPPET
  end

  def test_skips_a_package_and_removes_comments_in_a_greeting
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package require Tcl 8.6

      # Greets the user.
      proc greet {{name World}} {
          # The default is World
          return "Hello, $name!"
      }

      puts [greet]
    SOLUTION
      proc greet {{name World}} {
          return "Hello, $name!"
      }

      puts [greet]
    SNIPPET
  end
end
