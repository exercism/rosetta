require "test_helper"

class NimSnippetRulesTest < RosettaTest
  track "nim"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      proc double(number: int): int = number * 2



      proc triple(number: int): int = number * 3
    SOLUTION
      proc double(number: int): int = number * 2

      proc triple(number: int): int = number * 3
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      proc tag(name: string): string =
        "#" & name.toUpperAscii
    SOLUTION
      proc tag(name: string): string =
        "#" & name.toUpperAscii
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      proc double(number: int): int = number * 2

      import math
    SOLUTION
      proc double(number: int): int = number * 2

      import math
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #[ Adds two numbers ]#
      proc add(left, right: int): int =
        left + right
    SOLUTION
      proc add(left, right: int): int =
        left + right
    SNIPPET
  end

  def test_removes_block_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ##[ Adds two numbers ]##
      proc add(left, right: int): int =
        left + right
    SOLUTION
      proc add(left, right: int): int =
        left + right
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      proc add(left, right: int): int =
        left + right # The sum
    SOLUTION
      proc add(left, right: int): int =
        left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      proc add(left, right: int): int =
        # Add them
        left + right
    SOLUTION
      proc add(left, right: int): int =
        left + right
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ## Adds two numbers.
      proc add(left, right: int): int =
        ## Returns the sum.
        left + right
    SOLUTION
      proc add(left, right: int): int =
        left + right
    SNIPPET
  end

  def test_skips_exports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      export math

      proc double(number: int): int = number * 2
    SOLUTION
      proc double(number: int): int = number * 2
    SNIPPET
  end

  def test_skips_from_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      from math import sqrt

      proc root(number: float): float = sqrt(number)
    SOLUTION
      proc root(number: float): float = sqrt(number)
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import strutils

      proc shout(text: string): string = text.toUpperAscii
    SOLUTION
      proc shout(text: string): string = text.toUpperAscii
    SNIPPET
  end

  def test_skips_includes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      include helpers

      proc double(number: int): int = number * 2
    SOLUTION
      proc double(number: int): int = number * 2
    SNIPPET
  end

  def test_skips_several_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import strutils
      from math import sqrt
      include helpers

      proc double(number: int): int = number * 2
    SOLUTION
      proc double(number: int): int = number * 2
    SNIPPET
  end

  def test_cleans_a_proc_with_imports_includes_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import std/[strutils, sequtils]
      from math import sqrt
      include helpers
      export strutils

      ## Counts the vowels in a text.
      proc countVowels*(text: string): int =
        #[ Go through each letter ]#
        for letter in text.toLowerAscii: # one at a time
          if letter in "aeiou":
            result += 1



      echo countVowels("Nim")
    SOLUTION
      proc countVowels*(text: string): int =
        for letter in text.toLowerAscii:
          if letter in "aeiou":
            result += 1

      echo countVowels("Nim")
    SNIPPET
  end

  def test_cleans_a_module_with_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Leap years
      import strutils

      ##[ A year is a leap year when it divides by 4,
      unless it is a century that does not divide by 400. ]##
      proc isLeapYear*(year: int): bool =
        ## Checks the year.
        year mod 4 == 0 and (year mod 100 != 0 or year mod 400 == 0) # the rule

      proc century(year: int): int = year div 100 # which century
    SOLUTION
      proc isLeapYear*(year: int): bool =
        year mod 4 == 0 and (year mod 100 != 0 or year mod 400 == 0)

      proc century(year: int): int = year div 100
    SNIPPET
  end

  def test_cleans_a_type_with_an_export_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import tables
      export tables

      type
        ## A counter.
        Counter = object
          count: int # how many so far

      # Makes a counter
      proc newCounter(): Counter =
        Counter(count: 0)

      proc increment(counter: var Counter) =
        counter.count += 1 # one more
    SOLUTION
      type
        Counter = object
          count: int

      proc newCounter(): Counter =
        Counter(count: 0)

      proc increment(counter: var Counter) =
        counter.count += 1
    SNIPPET
  end
end
