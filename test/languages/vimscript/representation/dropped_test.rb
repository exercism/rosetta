require "test_helper"

class VimscriptRepresentationDroppedTest < RosettaTest
  track "vimscript"

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      " Adds two numbers
      function! Add(left, right) abort
        return a:left + a:right " The sum
      endfunction
    SOLUTION
      function! Add(left, right) abort
        return a:left + a:right
      endfunction
    SAME
  end

  def test_drops_runtime
    assert_same_representation <<~SOLUTION, <<~SAME
      runtime plugin/helpers.vim
      let count = 1
    SOLUTION
      let count = 1
    SAME
  end

  def test_drops_source
    assert_same_representation <<~SOLUTION, <<~SAME
      source helpers.vim
      let count = 1
    SOLUTION
      let count = 1
    SAME
  end

  def test_drops_vim9_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      vim9script
      # Adds two numbers
      def Add(left: number, right: number): number
        return left + right # The sum
      enddef
    SOLUTION
      vim9script
      def Add(left: number, right: number): number
        return left + right
      enddef
    SAME
  end
end
