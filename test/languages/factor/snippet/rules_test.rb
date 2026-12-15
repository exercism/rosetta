require "test_helper"

class FactorSnippetRulesTest < RosettaTest
  track "factor"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      IN: maths



      : double ( n -- m ) 2 * ;
    SOLUTION
      IN: maths

      : double ( n -- m ) 2 * ;
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      : greeting ( -- s ) "Hello! World" ;
      : shout ( -- s ) "! hi" ;
    SOLUTION
      : greeting ( -- s ) "Hello! World" ;
      : shout ( -- s ) "! hi" ;
    SNIPPET
  end

  def test_keeps_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      USING: kernel math ;
      IN: maths
      : double ( n -- m ) 2 * ;
    SOLUTION
      USING: kernel math ;
      IN: maths
      : double ( n -- m ) 2 * ;
    SNIPPET
  end

  def test_keeps_words_that_start_with_a_bang
    assert_snippet <<~SOLUTION, <<~SNIPPET
      : answer ( -- n ) 42 !important ;
    SOLUTION
      : answer ( -- n ) 42 !important ;
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      : answer ( -- n ) 42 ; ! Gives the answer
    SOLUTION
      : answer ( -- n ) 42 ;
    SNIPPET
  end

  def test_removes_comments_but_keeps_strings_on_the_same_line
    assert_snippet <<~SOLUTION, <<~SNIPPET
      : shout ( -- s ) "! hi" ; ! Says hi
    SOLUTION
      : shout ( -- s ) "! hi" ;
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ! Gives the answer
      : answer ( -- n ) 42 ;
    SOLUTION
      : answer ( -- n ) 42 ;
    SNIPPET
  end

  def test_removes_shebang
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #! Gives the answer
      : answer ( -- n ) 42 ;
    SOLUTION
      : answer ( -- n ) 42 ;
    SNIPPET
  end

  def test_leap_year_with_comments_and_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #! /usr/bin/env factor
      ! Leap years
      USING: kernel math ;
      IN: leap

      ! Divisible by 4, except centuries



      : leap-year? ( year -- ? ) ! the rule
          dup 100 divisor? 400 4 ? divisor? ;
    SOLUTION
      USING: kernel math ;
      IN: leap

      : leap-year? ( year -- ? )
          dup 100 divisor? 400 4 ? divisor? ;
    SNIPPET
  end

  def test_greeter_with_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      USING: io strings ;
      IN: greeter

      ! Says hello
      : greeting ( -- s ) "Hello! World" ; ! keeps the bang in the string

      ! Says it loud
      : shout ( -- s ) "! hi" ; ! a different bang
      : warn ( -- n ) 42 !important ;
    SOLUTION
      USING: io strings ;
      IN: greeter

      : greeting ( -- s ) "Hello! World" ;

      : shout ( -- s ) "! hi" ;
      : warn ( -- n ) 42 !important ;
    SNIPPET
  end

  def test_maths_with_comments_and_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET


      USE: math
      IN: maths

      : double ( n -- m ) 2 * ; ! twice

      ! Four times
      : quadruple ( n -- m ) double double ;


    SOLUTION
      USE: math
      IN: maths

      : double ( n -- m ) 2 * ;

      : quadruple ( n -- m ) double double ;
    SNIPPET
  end
end
