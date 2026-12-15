require "test_helper"

class SmlSnippetRulesTest < RosettaTest
  track "sml"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      val left = 1

      (* Next *)

      val right = 2
    SOLUTION
      val left = 1

      val right = 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      val greeting = "(* hello *)"
    SOLUTION
      val greeting = "(* hello *)"
    SNIPPET
  end

  def test_keeps_opens_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      val limit = 10
      open List

      fun small count = count < limit
    SOLUTION
      val limit = 10
      open List

      fun small count = count < limit
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fun add (left, right) = left + right (* Adds two numbers *)
    SOLUTION
      fun add (left, right) = left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (* Adds two numbers *)
      fun add (left, right) = left + right
    SOLUTION
      fun add (left, right) = left + right
    SNIPPET
  end

  def test_removes_line_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (*) Adds two numbers
      fun add (left, right) = left + right
    SOLUTION
      fun add (left, right) = left + right
    SNIPPET
  end

  def test_skips_opens
    assert_snippet <<~SOLUTION, <<~SNIPPET
      open List

      fun add (left, right) = left + right
    SOLUTION
      fun add (left, right) = left + right
    SNIPPET
  end

  def test_leap_year
    assert_snippet <<~SOLUTION, <<~SNIPPET


      open List
      open Option

      (* Says whether a year is a leap year. *)
      fun isLeapYear year =
        let
          fun divisibleBy n = year mod n = 0 (* helper *)
        in
          divisibleBy 4 andalso (not (divisibleBy 100) orelse divisibleBy 400)
        end



      (* Not used yet *)
      fun daysInYear year = if isLeapYear year then 366 else 365


    SOLUTION
      fun isLeapYear year =
        let
          fun divisibleBy n = year mod n = 0
        in
          divisibleBy 4 andalso (not (divisibleBy 100) orelse divisibleBy 400)
        end

      fun daysInYear year = if isLeapYear year then 366 else 365
    SNIPPET
  end

  def test_bank_account
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (* A bank account, as a record *)
      open Option

      type account = {name : string, balance : int ref}

      (* Opens an account with nothing in it. *)
      fun openAccount name = {name = name, balance = ref 0} (* start empty *)

      fun deposit ({balance, ...} : account) amount =
        (* only positive amounts *)
        if amount > 0 then balance := !balance + amount else ()

      val note = "(* not a comment *)"
    SOLUTION
      type account = {name : string, balance : int ref}

      fun openAccount name = {name = name, balance = ref 0}

      fun deposit ({balance, ...} : account) amount =
        if amount > 0 then balance := !balance + amount else ()

      val note = "(* not a comment *)"
    SNIPPET
  end

  def test_reverse_a_list
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (* Reverses a list. *)
      fun reverse items =
        case items of
            [] => []
          | first :: rest => reverse rest @ [first] (* append at the end *)


      val limit = 10
      open Option

      fun small count = count < limit (* is it small? *)
    SOLUTION
      fun reverse items =
        case items of
            [] => []
          | first :: rest => reverse rest @ [first]

      val limit = 10
      open Option

      fun small count = count < limit
    SNIPPET
  end
end
