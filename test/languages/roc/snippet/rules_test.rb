require "test_helper"

class RocSnippetRulesTest < RosettaTest
  track "roc"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      left = 1

      # Next

      right = 2
    SOLUTION
      left = 1

      right = 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      tag = "#1"
    SOLUTION
      tag = "#1"
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      limit = 10
      import Helpers exposing [shout]

      small = |count| count < limit
    SOLUTION
      limit = 10
      import Helpers exposing [shout]

      small = |count| count < limit
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add = |left, right| left + right # Adds two numbers
    SOLUTION
      add = |left, right| left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      add = |left, right| left + right
    SOLUTION
      add = |left, right| left + right
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ## Adds two numbers
      add = |left, right| left + right
    SOLUTION
      add = |left, right| left + right
    SNIPPET
  end

  def test_skips_imports_over_several_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Helpers exposing [
          shout,
          whisper,
      ]

      add = |left, right| left + right
    SOLUTION
      add = |left, right| left + right
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Helpers exposing [shout]

      add = |left, right| left + right
    SOLUTION
      add = |left, right| left + right
    SNIPPET
  end

  def test_skips_module_header_over_several_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module [
          add,
          subtract,
      ]

      add = |left, right| left + right
    SOLUTION
      add = |left, right| left + right
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module [add]

      add = |left, right| left + right
    SOLUTION
      add = |left, right| left + right
    SNIPPET
  end

  def test_leap_year
    assert_snippet <<~SOLUTION, <<~SNIPPET


      module [is_leap_year, days_in_year]

      import Helpers exposing [divisible]
      import Dates

      ## Says whether a year is a leap year.
      is_leap_year = |year| {
          check = |n| year % n == 0 # helper
          check(4) and (!check(100) or check(400))
      }



      # Not used yet
      days_in_year = |year| if is_leap_year(year) 366 else 365


    SOLUTION
      is_leap_year = |year| {
          check = |n| year % n == 0
          check(4) and (!check(100) or check(400))
      }

      days_in_year = |year| if is_leap_year(year) 366 else 365
    SNIPPET
  end

  def test_bank_account
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # A bank account, as a record
      module [open_account, deposit]

      import Helpers

      Account : { name : Str, balance : I64 }

      ## Opens an account with nothing in it.
      open_account = |name| { name, balance: 0 } # start empty

      deposit = |account, amount| {
          # only positive amounts
          if amount > 0 { { ..account, balance: account.balance + amount } } else { account }
      }

      note = "# not a comment"
    SOLUTION
      Account : { name : Str, balance : I64 }

      open_account = |name| { name, balance: 0 }

      deposit = |account, amount| {
          if amount > 0 { { ..account, balance: account.balance + amount } } else { account }
      }

      note = "# not a comment"
    SNIPPET
  end

  def test_reverse_a_list
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ## Reverses a list.
      reverse = |items| match items {
          [] => []
          [first, ..rest] => List.append(reverse(rest), first) # at the end
      }


      limit = 10
      import Helpers

      small = |count| count < limit # is it small?
    SOLUTION
      reverse = |items| match items {
          [] => []
          [first, ..rest] => List.append(reverse(rest), first)
      }

      limit = 10
      import Helpers

      small = |count| count < limit
    SNIPPET
  end
end
