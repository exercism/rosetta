require "test_helper"

class CoffeescriptSnippetRulesTest < RosettaTest
  track "coffeescript"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      one = 1



      two = 2
    SOLUTION
      one = 1

      two = 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      greeting = "Hello #{name} # world"
    SOLUTION
      greeting = "Hello #{name} # world"
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ###
      Adds two numbers
      ###
      add = (left, right) -> left + right
    SOLUTION
      add = (left, right) -> left + right
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add = (left, right) -> left + right # The sum
    SOLUTION
      add = (left, right) -> left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      add = (left, right) -> left + right
    SOLUTION
      add = (left, right) -> left + right
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      one = 1


    SOLUTION
      one = 1
    SNIPPET
  end

  def test_removes_comments_and_blank_lines_in_a_class
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Tracks one account
      class Account
        # The balance
        balance: 100 # pounds


        # How far two balances are apart
        distance: (other) -> Math.abs(@balance - other)
    SOLUTION
      class Account
        balance: 100

        distance: (other) -> Math.abs(@balance - other)
    SNIPPET
  end

  def test_removes_block_comments_and_keeps_markers_in_strings
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      ###
      Greets people
      ###
      note = "see # not a comment"

      # Says hello
      greet = (name) ->
        # say hello
        "Hello, #{name}!" # done



      # Shouts a greeting
      shout = (name) -> greet(name).toUpperCase()
    SOLUTION
      note = "see # not a comment"

      greet = (name) ->
        "Hello, #{name}!"

      shout = (name) -> greet(name).toUpperCase()
    SNIPPET
  end

  def test_removes_comments_and_block_comments_around_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Doubles a number
      twice = (count) ->
        # multiply
        count * 2 # twice

      ###
      Counts the weekend days
      ###
      weekends = (dates) -> (date for date in dates when date.getDay() in [0, 6]).length
    SOLUTION
      twice = (count) ->
        count * 2

      weekends = (dates) -> (date for date in dates when date.getDay() in [0, 6]).length
    SNIPPET
  end
end
