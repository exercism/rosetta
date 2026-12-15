require "test_helper"

class EighthSnippetRulesTest < RosettaTest
  track "8th"

  def test_code_that_does_not_parse
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      \ Doubles a number
      : double ( 2 n:* ; \ Done
    SOLUTION
      \ Doubles a number
      : double ( 2 n:* ; \ Done
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      : label "\ not a comment" ;
    SOLUTION
      : label "\ not a comment" ;
    SNIPPET
  end

  def test_keeps_needs_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      : double 2 n:* ;
      needs types/set
      : twice 2 n:* ;
    SOLUTION
      : double 2 n:* ;
      needs types/set
      : twice 2 n:* ;
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      : double (* Doubles a number *)
        2 n:* ;
    SOLUTION
      : double
        2 n:* ;
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~'SOLUTION', <<~SNIPPET
      \ Doubles a number
      : double 2 n:* ; \ Done
    SOLUTION
      : double 2 n:* ;
    SNIPPET
  end

  def test_removes_double_dash_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      : double -- Doubles a number
        2 n:* ;
    SOLUTION
      : double
        2 n:* ;
    SNIPPET
  end

  def test_removes_sed_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      : double SED: n -- n
        2 n:* ;
    SOLUTION
      : double
        2 n:* ;
    SNIPPET
  end

  def test_removes_stack_effect_comments
    assert_snippet <<~'SOLUTION', <<~SNIPPET
      : double \ n -- n
        2 n:* ;
    SOLUTION
      : double
        2 n:* ;
    SNIPPET
  end

  def test_skips_needs
    assert_snippet <<~SOLUTION, <<~SNIPPET
      needs types/set
      needs exercism/test

      : double 2 n:* ;
    SOLUTION
      : double 2 n:* ;
    SNIPPET
  end

  def test_combines_comments_needs_and_stack_effects
    assert_snippet <<~'SOLUTION', <<~SNIPPET
      \ Leap year check.
      needs types/set
      needs exercism/test

      (* A year is a leap year if it divides by 4,
         but not by 100, unless it divides by 400. *)
      : leap? \ n -- f
        dup 400 n:mod 0 n:= if drop true ;then
        dup 100 n:mod 0 n:= if drop false ;then
        4 n:mod 0 n:= ; \ done
    SOLUTION
      : leap?
        dup 400 n:mod 0 n:= if drop true ;then
        dup 100 n:mod 0 n:= if drop false ;then
        4 n:mod 0 n:= ;
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings_and_keeps_needs_below_code
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      : label "\ not a comment" ;   \ a string

      : double -- Doubles a number
        2 n:* ;

      needs types/set

      : twice SED: n -- n
        2 n:* ;
    SOLUTION
      : label "\ not a comment" ;

      : double
        2 n:* ;

      needs types/set

      : twice
        2 n:* ;
    SNIPPET
  end

  def test_removes_comments_in_definitions
    assert_snippet <<~'SOLUTION', <<~SNIPPET
      needs types/set

      \ Counts the items.
      var total

      : count (* the length *)
        a:len ;

      : add! \ add to the total
        total @ n:+ total ! ;
    SOLUTION
      var total

      : count
        a:len ;

      : add!
        total @ n:+ total ! ;
    SNIPPET
  end
end
