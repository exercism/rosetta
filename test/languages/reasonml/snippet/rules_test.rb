require "test_helper"

class ReasonmlSnippetRulesTest < RosettaTest
  track "reasonml"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let one = 1;



      let two = 2;
    SOLUTION
      let one = 1;

      let two = 2;
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let note = "// not a comment /* either */";
    SOLUTION
      let note = "// not a comment /* either */";
    SNIPPET
  end

  def test_keeps_local_open
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let last = items => List.(head(reverse(items)));
    SOLUTION
      let last = items => List.(head(reverse(items)));
    SNIPPET
  end

  def test_keeps_opens_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let limit = 10;
      open Belt;

      let small = count => count < limit;
    SOLUTION
      let limit = 10;
      open Belt;

      let small = count => count < limit;
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds two numbers */
      let add = (left, right) => left + right;
    SOLUTION
      let add = (left, right) => left + right;
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let add = (left, right) => left + right; // the sum
    SOLUTION
      let add = (left, right) => left + right;
    SNIPPET
  end

  def test_removes_comments_inside_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let add = (left, right) => {
        // the sum
        left + right;
      };
    SOLUTION
      let add = (left, right) => {
        left + right;
      };
    SNIPPET
  end

  def test_removes_comments_from_types_with_one_constructor
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* The only shape */
      type shape = Circle(float);
    SOLUTION
      type shape = Circle(float);
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      let add = (left, right) => left + right;
    SOLUTION
      let add = (left, right) => left + right;
    SNIPPET
  end

  def test_skips_opens
    assert_snippet <<~SOLUTION, <<~SNIPPET
      open Belt;
      open! Js;

      let double = count => count * 2;
    SOLUTION
      let double = count => count * 2;
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      let one = 1;


    SOLUTION
      let one = 1;
    SNIPPET
  end

  def test_leap_year
    assert_snippet <<~SOLUTION, <<~SNIPPET


      open Belt;
      open! Js;

      /** Says whether a year is a leap year. */
      let isLeapYear = year => {
        let divisibleBy = n => year mod n == 0; /* helper */
        divisibleBy(4) && (!divisibleBy(100) || divisibleBy(400));
      };



      // Not used yet
      let daysInYear = year => isLeapYear(year) ? 366 : 365;


    SOLUTION
      let isLeapYear = year => {
        let divisibleBy = n => year mod n == 0;
        divisibleBy(4) && (!divisibleBy(100) || divisibleBy(400));
      };

      let daysInYear = year => isLeapYear(year) ? 366 : 365;
    SNIPPET
  end

  def test_bank_account
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* A bank account, as a record */
      open Belt;

      type account = {
        name: string,
        mutable balance: int,
      };

      // Opens an account with nothing in it.
      let openAccount = name => {name, balance: 0}; /* start empty */

      let deposit = (account, amount) => {
        // only positive amounts
        if (amount > 0) {
          account.balance = account.balance + amount;
        };
        account;
      };

      let note = "/* not a comment */";
    SOLUTION
      type account = {
        name: string,
        mutable balance: int,
      };

      let openAccount = name => {name, balance: 0};

      let deposit = (account, amount) => {
        if (amount > 0) {
          account.balance = account.balance + amount;
        };
        account;
      };

      let note = "/* not a comment */";
    SNIPPET
  end

  def test_reverse_a_list
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /** Reverses a list. */
      let rec reverse = items =>
        switch (items) {
        | [] => []
        | [first, ...rest] => reverse(rest) @ [first] /* append at the end */
        };


      let limit = 10;
      open Belt;

      let small = count => count < limit; // is it small?
    SOLUTION
      let rec reverse = items =>
        switch (items) {
        | [] => []
        | [first, ...rest] => reverse(rest) @ [first]
        };

      let limit = 10;
      open Belt;

      let small = count => count < limit;
    SNIPPET
  end
end
