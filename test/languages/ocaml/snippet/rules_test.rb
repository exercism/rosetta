require "test_helper"

class OCamlSnippetRulesTest < RosettaTest
  track "ocaml"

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
      let note = "(* not a comment *)"
    SOLUTION
      let note = "(* not a comment *)"
    SNIPPET
  end

  def test_keeps_local_open
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let last items = List.(hd (rev items))
    SOLUTION
      let last items = List.(hd (rev items))
    SNIPPET
  end

  def test_keeps_opens_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let limit = 10
      open Base

      let small count = count < limit
    SOLUTION
      let limit = 10
      open Base

      let small count = count < limit
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let add left right = left + right (* the sum *)
    SOLUTION
      let add left right = left + right
    SNIPPET
  end

  def test_removes_comments_inside_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let add left right =
        (* the sum *)
        left + right
    SOLUTION
      let add left right =
        left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (* Adds two numbers *)
      let add left right = left + right
    SOLUTION
      let add left right = left + right
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (** Adds two numbers *)
      let add left right = left + right
    SOLUTION
      let add left right = left + right
    SNIPPET
  end

  def test_skips_opens
    assert_snippet <<~SOLUTION, <<~SNIPPET
      open Base
      open! Core

      let double count = count * 2
    SOLUTION
      let double count = count * 2
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      let one = 1


    SOLUTION
      let one = 1
    SNIPPET
  end

  def test_leap_year
    assert_snippet <<~SOLUTION, <<~SNIPPET


      open Base
      open! Core

      (** Says whether a year is a leap year. *)
      let is_leap_year year =
        let divisible_by n = year mod n = 0 in (* helper *)
        divisible_by 4 && (not (divisible_by 100) || divisible_by 400)



      (* Not used yet *)
      let days_in_year year = if is_leap_year year then 366 else 365


    SOLUTION
      let is_leap_year year =
        let divisible_by n = year mod n = 0 in
        divisible_by 4 && (not (divisible_by 100) || divisible_by 400)

      let days_in_year year = if is_leap_year year then 366 else 365
    SNIPPET
  end

  def test_bank_account
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (* A bank account, as a record *)
      open Base

      type account = { name : string; mutable balance : int }

      (** Opens an account with nothing in it. *)
      let open_account name = { name; balance = 0 } (* start empty *)

      let deposit account amount =
        (* only positive amounts *)
        if amount > 0 then account.balance <- account.balance + amount;
        account

      let note = "(* not a comment *)"

      (** The current balance. *)
      let balance account = account.balance
    SOLUTION
      type account = { name : string; mutable balance : int }

      let open_account name = { name; balance = 0 }

      let deposit account amount =
        if amount > 0 then account.balance <- account.balance + amount;
        account

      let note = "(* not a comment *)"

      let balance account = account.balance
    SNIPPET
  end

  def test_reverse_a_list
    assert_snippet <<~SOLUTION, <<~SNIPPET
      (** Reverses a list. *)
      let rec reverse items =
        match items with
        | [] -> []
        | first :: rest -> reverse rest @ [ first ] (* append at the end *)


      let limit = 10
      open Base

      let small count = count < limit (* is it small? *)
    SOLUTION
      let rec reverse items =
        match items with
        | [] -> []
        | first :: rest -> reverse rest @ [ first ]

      let limit = 10
      open Base

      let small count = count < limit
    SNIPPET
  end
end
