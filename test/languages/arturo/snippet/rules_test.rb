require "test_helper"

class ArturoSnippetRulesTest < RosettaTest
  track "arturo"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      [home away result]: split.by: ";" line
    SOLUTION
      [home away result]: split.by: ";" line
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double: function [number][
          number * 2 ; the answer
      ]
    SOLUTION
      double: function [number][
          number * 2
      ]
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ; Doubles a number
      double: function [number][
          ; The answer
          number * 2
      ]
    SOLUTION
      double: function [number][
          number * 2
      ]
    SNIPPET
  end

  def test_leap_year_with_comments_and_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ; Leap years
      import 'unitt

      ; Divisible by 4, except centuries



      leap?: function [year][ ; the rule
          ; four, then hundred, then four hundred
          and? -> zero? year % 4
               -> or? -> not? zero? year % 100 -> zero? year % 400
      ]
    SOLUTION
      import 'unitt

      leap?: function [year][
          and? -> zero? year % 4
               -> or? -> not? zero? year % 100 -> zero? year % 400
      ]
    SNIPPET
  end

  def test_split_line_with_semicolons_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ; Splits a line
      split-line: function [line][
          [home away result]: split.by: ";" line ; the semicolon in the string stays
          ; the pieces
          @[home away result]
      ]

      separator: {a;b} ; braces too
    SOLUTION
      split-line: function [line][
          [home away result]: split.by: ";" line
          @[home away result]
      ]

      separator: {a;b}
    SNIPPET
  end

  def test_counter_with_blank_lines_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET


      ; A counter
      count: 0 ; starts at zero


      increment: function [][count: count + 1] ; adds one

      ; Prints it
      show: function [][print count]


    SOLUTION
      count: 0

      increment: function [][count: count + 1]

      show: function [][print count]
    SNIPPET
  end
end
