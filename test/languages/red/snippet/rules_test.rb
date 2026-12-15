require "test_helper"

class RedSnippetRulesTest < RosettaTest
  track "red"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double: func [n] [n * 2]



      triple: func [n] [n * 3]
    SOLUTION
      double: func [n] [n * 2]

      triple: func [n] [n * 3]
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      separator: "a;b"
    SOLUTION
      separator: "a;b"
    SNIPPET
  end

  def test_keeps_semicolons_in_braced_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      separator: {a;b}
    SOLUTION
      separator: {a;b}
    SNIPPET
  end

  def test_removes_a_header_over_several_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Red [
      	Title: "Maths"
      ]

      double: func [n] [n * 2]
    SOLUTION
      double: func [n] [n * 2]
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double: func [n] [n * 2] ; Doubles a number
    SOLUTION
      double: func [n] [n * 2]
    SNIPPET
  end

  def test_removes_comments_after_strings_with_semicolons
    assert_snippet <<~SOLUTION, <<~SNIPPET
      separator: "a;b" ; Splits words
    SOLUTION
      separator: "a;b"
    SNIPPET
  end

  def test_removes_comments_inside_blocks
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double: func [n] [
      	; Doubles a number
      	n * 2
      ]
    SOLUTION
      double: func [n] [
      	n * 2
      ]
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ; Doubles a number
      double: func [n] [n * 2]
    SOLUTION
      double: func [n] [n * 2]
    SNIPPET
  end

  def test_removes_the_header_below_a_comment
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ; Maths
      Red []

      double: func [n] [n * 2]
    SOLUTION
      double: func [n] [n * 2]
    SNIPPET
  end

  def test_removes_the_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Red []

      double: func [n] [n * 2]
    SOLUTION
      double: func [n] [n * 2]
    SNIPPET
  end

  def test_leap_year_with_a_header_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ; Leap years
      Red [
      	Title: "Leap"
      	Needs: 'View
      ]

      ; Divisible by 4, except centuries



      leap-year?: func [year] [ ; the rule
      	all [
      		0 = (year % 4) ; every fourth year
      		any [0 <> (year % 100) 0 = (year % 400)]
      	]
      ]
    SOLUTION
      leap-year?: func [year] [
      	all [
      		0 = (year % 4)
      		any [0 <> (year % 100) 0 = (year % 400)]
      	]
      ]
    SNIPPET
  end

  def test_join_words_with_semicolons_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Red []

      separator: "a;b" ; keeps the semicolon in the string
      note: {Say; hello} ; braces too

      ; Joins two words
      join-words: func [left right] [
      	; the pieces
      	rejoin [left separator right]
      ]
    SOLUTION
      separator: "a;b"
      note: {Say; hello}

      join-words: func [left right] [
      	rejoin [left separator right]
      ]
    SNIPPET
  end

  def test_counter_with_blank_lines_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET


      ; A tiny counter
      count: 0 ; starts at zero


      increment: does [count: count + 1] ; adds one

      ; Prints it
      show: does [print count]


    SOLUTION
      count: 0

      increment: does [count: count + 1]

      show: does [print count]
    SNIPPET
  end
end
