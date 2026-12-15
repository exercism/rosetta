require "test_helper"

class EuphoriaSnippetRulesTest < RosettaTest
  track "euphoria"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      constant ONE = 1



      constant TWO = 2
    SOLUTION
      constant ONE = 1

      constant TWO = 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      sequence line = "-- not a comment"
      sequence note = "/* not a comment */"
    SOLUTION
      sequence line = "-- not a comment"
      sequence note = "/* not a comment */"
    SNIPPET
  end

  def test_keeps_includes_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function one()
          return 1
      end function

      include std/math.e
    SOLUTION
      function one()
          return 1
      end function

      include std/math.e
    SNIPPET
  end

  def test_keeps_public_includes_at_top
    assert_snippet <<~SOLUTION, <<~SNIPPET
      public include std/math.e

      function one()
          return 1
      end function
    SOLUTION
      public include std/math.e

      function one()
          return 1
      end function
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Says one */
      function one()
          return 1 /* the answer */
      end function
    SOLUTION
      function one()
          return 1
      end function
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function one()
          return 1 -- the answer
      end function
    SOLUTION
      function one()
          return 1
      end function
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Says one
      function one()
          return 1
      end function
    SOLUTION
      function one()
          return 1
      end function
    SNIPPET
  end

  def test_removes_shebang
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env eui
      function one()
          return 1
      end function
    SOLUTION
      function one()
          return 1
      end function
    SNIPPET
  end

  def test_skips_includes_with_namespaces
    assert_snippet <<~SOLUTION, <<~SNIPPET
      include std/math.e as math

      function one()
          return 1
      end function
    SOLUTION
      function one()
          return 1
      end function
    SNIPPET
  end

  def test_skips_includes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      include std/math.e

      function one()
          return 1
      end function
    SOLUTION
      function one()
          return 1
      end function
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      constant ONE = 1


    SOLUTION
      constant ONE = 1
    SNIPPET
  end

  def test_leap_year_with_comments_and_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env eui
      -- Leap years
      include std/math.e

      /* Divisible by 4,
         except centuries */
      public function leap_year(integer year)
          -- the rule



          return remainder(year, 4) = 0 and (remainder(year, 100) != 0 or remainder(year, 400) = 0) -- done
      end function
    SOLUTION
      public function leap_year(integer year)

          return remainder(year, 4) = 0 and (remainder(year, 100) != 0 or remainder(year, 400) = 0)
      end function
    SNIPPET
  end

  def test_score_with_includes_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Scores a word
      public include std/sequence.e as seq

      constant POINTS = {1, 3, 3, 2} -- by letter

      public function score(sequence word)
          integer total = 0 /* running total */
          for i = 1 to length(word) do
              total += POINTS[i]
          end for
          return total
      end function

      include std/math.e
    SOLUTION
      public include std/sequence.e as seq

      constant POINTS = {1, 3, 3, 2}

      public function score(sequence word)
          integer total = 0
          for i = 1 to length(word) do
              total += POINTS[i]
          end for
          return total
      end function

      include std/math.e
    SNIPPET
  end

  def test_greet_with_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET


      include std/text.e as text

      sequence note = "-- not a comment"
      sequence block = "/* nor this */"

      procedure greet(sequence name) -- says hello
          puts(1, "Hello, " & name & "!") /* greeting */
      end procedure


    SOLUTION
      sequence note = "-- not a comment"
      sequence block = "/* nor this */"

      procedure greet(sequence name)
          puts(1, "Hello, " & name & "!")
      end procedure
    SNIPPET
  end
end
