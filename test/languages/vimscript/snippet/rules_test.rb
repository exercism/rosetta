require "test_helper"

class VimscriptSnippetRulesTest < RosettaTest
  track "vimscript"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      let greeting = "Say \"hi\" " . 'to "all"'
    SOLUTION
      let greeting = "Say \"hi\" " . 'to "all"'
    SNIPPET
  end

  def test_keeps_indented_code_after_top_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      " Returns a clock.

        function s:ToString() dict
          return self.hours
        endfunction

      function! Clock(hours) abort
        return {}
      endfunction
    SOLUTION
        function s:ToString() dict
          return self.hours
        endfunction

      function! Clock(hours) abort
        return {}
      endfunction
    SNIPPET
  end

  def test_keeps_scriptencoding_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let count = 1
      scriptencoding utf-8
      let total = count
    SOLUTION
      let count = 1
      scriptencoding utf-8
      let total = count
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function! Add(left, right) abort
        return a:left + a:right " The sum
      endfunction
    SOLUTION
      function! Add(left, right) abort
        return a:left + a:right
      endfunction
    SNIPPET
  end

  def test_removes_comments_on_continued_lines
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      let total = 1
      \ + 2
      "\ The second number
      \ + 3
    SOLUTION
      let total = 1
      \ + 2
      \ + 3
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      " Adds two numbers
      function! Add(left, right) abort
        return a:left + a:right
      endfunction
    SOLUTION
      function! Add(left, right) abort
        return a:left + a:right
      endfunction
    SNIPPET
  end

  def test_removes_vim9_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      vim9script
      # Adds two numbers
      def Add(left: number, right: number): number
        return left + right # The sum
      enddef
    SOLUTION
      def Add(left: number, right: number): number
        return left + right
      enddef
    SNIPPET
  end

  def test_skips_scriptencoding_and_vim9script
    assert_snippet <<~SOLUTION, <<~SNIPPET
      scriptencoding utf-8
      vim9script

      def Add(left: number, right: number): number
        return left + right
      enddef
    SOLUTION
      def Add(left: number, right: number): number
        return left + right
      enddef
    SNIPPET
  end

  def test_skips_scriptencoding
    assert_snippet <<~SOLUTION, <<~SNIPPET
      scriptencoding utf-8

      function! Truncate(phrase) abort
        return strcharpart(a:phrase, 0, 5)
      endfunction
    SOLUTION
      function! Truncate(phrase) abort
        return strcharpart(a:phrase, 0, 5)
      endfunction
    SNIPPET
  end

  def test_skips_vim9script
    assert_snippet <<~SOLUTION, <<~SNIPPET
      vim9script

      def Add(left: number, right: number): number
        return left + right
      enddef
    SOLUTION
      def Add(left: number, right: number): number
        return left + right
      enddef
    SNIPPET
  end

  def test_leap_year_with_comments_and_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      scriptencoding utf-8
      " Leap years

      " Divisible by 4, except centuries



      function! LeapYear(year) abort " the rule
        " four, then hundred, then four hundred
        return a:year % 4 == 0 && (a:year % 100 != 0 || a:year % 400 == 0)
      endfunction
    SOLUTION
      function! LeapYear(year) abort
        return a:year % 4 == 0 && (a:year % 100 != 0 || a:year % 400 == 0)
      endfunction
    SNIPPET
  end

  def test_greet_with_a_hash_in_a_string
    assert_snippet <<~SOLUTION, <<~SNIPPET
      vim9script
      # Greets people
      def Greet(name: string): string
        # the greeting
        return "Hello, #" .. name # the hash in the string stays
      enddef

      def Shout(name: string): string
        return toupper(Greet(name)) # loud
      enddef
    SOLUTION
      def Greet(name: string): string
        return "Hello, #" .. name
      enddef

      def Shout(name: string): string
        return toupper(Greet(name))
      enddef
    SNIPPET
  end

  def test_counter_with_comments_and_encoding_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET


      " A counter
      let s:count = 0 " starts at zero


      function! Increment() abort
        let s:count += 1 " adds one
        return s:count
      endfunction

      scriptencoding utf-8
    SOLUTION
      let s:count = 0

      function! Increment() abort
        let s:count += 1
        return s:count
      endfunction

      scriptencoding utf-8
    SNIPPET
  end
end
