require "test_helper"

class JSnippetRulesTest < RosettaTest
  track "j"

  def test_code_that_does_not_parse
    assert_snippet <<~SOLUTION, <<~SNIPPET
      leap =: (0 = 4&|
    SOLUTION
      leap =: (0 = 4&|
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      label =: 'NB. total'
    SOLUTION
      label =: 'NB. total'
    SNIPPET
  end

  def test_keeps_requires_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      total =: +/
      require 'strings'
      double =: +:
    SOLUTION
      total =: +/
      require 'strings'
      double =: +:
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      NB. Adds up the items
      total =: +/ NB. Sum
    SOLUTION
      total =: +/
    SNIPPET
  end

  def test_removes_load
    assert_snippet <<~SOLUTION, <<~SNIPPET
      load 'helpers.ijs'

      total =: +/
    SOLUTION
      total =: +/
    SNIPPET
  end

  def test_removes_note_blocks
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Note 'Total'
      Adds up the items.
      )
      total =: +/
    SOLUTION
      total =: +/
    SNIPPET
  end

  def test_removes_require
    assert_snippet <<~SOLUTION, <<~SNIPPET
      require 'strings'

      total =: +/
    SOLUTION
      total =: +/
    SNIPPET
  end

  def test_removes_shebang
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/ijconsole
      total =: +/
    SOLUTION
      total =: +/
    SNIPPET
  end

  def test_combines_comments_imports_note_blocks_and_trimming
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/ijconsole
      NB. Leap year check.
      require 'strings'
      load 'helpers.ijs'

      Note 'Rule'
      A year is a leap year if it divides by 4,
      but not by 100, unless it divides by 400.
      )

      leapYear =: [: -.@-:/ 0 = 4 100 400&| NB. odd number of divisors


      NB. done
    SOLUTION
      leapYear =: [: -.@-:/ 0 = 4 100 400&|
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings_and_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      require 'strings'

      label =: 'NB. total'   NB. the label

      distance =: {{
        NB. count the differences
        different =. x ~: y


        +/ different
      }}
    SOLUTION
      label =: 'NB. total'

      distance =: {{
        different =. x ~: y

        +/ different
      }}
    SNIPPET
  end

  def test_keeps_requires_below_code_and_removes_comments_in_definitions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      NB. Counts the steps.
      require 'general/misc'

      steps =: {{
        count =. 0
        while. y > 1 do. NB. until one
          y =. (-:y)`(>:3*y) @. (2|y)
          count =. >: count
        end.
        count
      }}

      require 'strings'
    SOLUTION
      steps =: {{
        count =. 0
        while. y > 1 do.
          y =. (-:y)`(>:3*y) @. (2|y)
          count =. >: count
        end.
        count
      }}

      require 'strings'
    SNIPPET
  end
end
