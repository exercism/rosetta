require "test_helper"

class FSharpSnippetRulesTest < RosettaTest
  track "fsharp"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let one = 1



      let two = 2
    SOLUTION
      let one = 1

      let two = 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let url = "https://exercism.org"
      let note = "(* not a comment *)"
    SOLUTION
      let url = "https://exercism.org"
      let note = "(* not a comment *)"
    SNIPPET
  end

  def test_keeps_nested_module_line
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let one = 1

      module Helpers =
          let twice number = number * 2
    SOLUTION
      let one = 1

      module Helpers =
          let twice number = number * 2
    SNIPPET
  end

  def test_keeps_opens_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let one = 1

      open System

      let two = 2
    SOLUTION
      let one = 1

      open System

      let two = 2
    SNIPPET
  end

  def test_keeps_the_module_line_if_nothing_else_is_left
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Leap
      // Your code goes here
    SOLUTION
      module Leap
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (* Adds two numbers.
         It does this by addition. *)
      let add left right = left + right (* The sum *)
    SOLUTION
      let add left right = left + right
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let add left right = left + right // The sum
    SOLUTION
      let add left right = left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      let add left right = left + right
    SOLUTION
      let add left right = left + right
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /// <summary>Adds two numbers</summary>
      /// <param name="left">The first number</param>
      let add left right = left + right
    SOLUTION
      let add left right = left + right
    SNIPPET
  end

  def test_skips_module_header_and_opens
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Leap

      open System
      open System.Collections.Generic

      let leapYear year = year % 4 = 0
    SOLUTION
      let leapYear year = year % 4 = 0
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Leap

      let leapYear year = year % 4 = 0
    SOLUTION
      let leapYear year = year % 4 = 0
    SNIPPET
  end

  def test_unindents_several_lines_inside_a_module
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Helpers =
          let one = 1

          let twice number =
              number * 2

          let two = twice one
    SOLUTION
      let one = 1

      let twice number =
          number * 2

      let two = twice one
    SNIPPET
  end

  def test_skips_namespace_and_module_headers
    assert_snippet <<~SOLUTION, <<~SNIPPET
      namespace Exercism

      module Helpers =
          let twice number = number * 2
    SOLUTION
      let twice number = number * 2
    SNIPPET
  end

  def test_leap_year
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Leap

      open System
      open System.Collections.Generic

      /// Says whether a year is a leap year.
      let leapYear (year: int) =
          let divisibleBy n = year % n = 0 // helper
          divisibleBy 4 && (not (divisibleBy 100) || divisibleBy 400)



      // Not used yet
      let daysInYear year = if leapYear year then 366 else 365

    SOLUTION
      let leapYear (year: int) =
          let divisibleBy n = year % n = 0
          divisibleBy 4 && (not (divisibleBy 100) || divisibleBy 400)

      let daysInYear year = if leapYear year then 366 else 365
    SNIPPET
  end

  def test_reverse_a_list
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Reverse

      /// Reverses a list.
      let rec reverse items =
          match items with
          | [] -> []
          | first :: rest -> reverse rest @ [ first ] (* append at the end *)


      let limit = 10
      open System

      let small count = count < limit // is it small?
    SOLUTION
      let rec reverse items =
          match items with
          | [] -> []
          | first :: rest -> reverse rest @ [ first ]

      let limit = 10
      open System

      let small count = count < limit
    SNIPPET
  end

  def test_bank_account
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // A bank account, as a record
      module BankAccount

      open System

      type Account = { Name: string; mutable Balance: int }

      /// Opens an account with nothing in it.
      let openAccount name = { Name = name; Balance = 0 } (* start empty *)

      let deposit account amount =
          // only positive amounts
          if amount > 0 then account.Balance <- account.Balance + amount
          account

      let note = "(* not a comment *)"
    SOLUTION
      type Account = { Name: string; mutable Balance: int }

      let openAccount name = { Name = name; Balance = 0 }

      let deposit account amount =
          if amount > 0 then account.Balance <- account.Balance + amount
          account

      let note = "(* not a comment *)"
    SNIPPET
  end
end
