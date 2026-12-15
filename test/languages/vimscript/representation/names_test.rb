require "test_helper"

class VimscriptRepresentationNamesTest < RosettaTest
  track "vimscript"

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        function! Greet(name) abort
          return a:name
        endfunction
      SOLUTION
      placeholders: %w[Greet name],
      unchanged: []
    )
  end

  def test_renames_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        function! Repeat(text, count = 1)
          return repeat(a:text, a:count)
        endfunction
      SOLUTION
      placeholders: %w[Repeat text count],
      unchanged: %w[repeat]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        function! Total(items) abort
          let sum = len(a:items)
          return sum
        endfunction
      SOLUTION
      placeholders: %w[Total items sum],
      unchanged: %w[len]
    )
  end

  def test_renames_script_variables
    assert_names(
      <<~SOLUTION,
        let s:count = 0
        let s:count += 1
      SOLUTION
      placeholders: %w[count],
      unchanged: []
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for word in words
          echo word
        endfor
      SOLUTION
      placeholders: %w[word],
      unchanged: %w[words]
    )
  end

  def test_renames_list_targets
    assert_names(
      <<~SOLUTION,
        let [first; rest] = items
      SOLUTION
      placeholders: %w[first rest],
      unchanged: %w[items]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        let Double = {value -> value * 2}
      SOLUTION
      placeholders: %w[Double value],
      unchanged: []
    )
  end

  def test_renames_dictionary_functions
    assert_names(
      <<~SOLUTION,
        function! s:stack.Push(item) dict
        endfunction
      SOLUTION
      placeholders: %w[Push item],
      unchanged: %w[stack]
    )
  end

  def test_renames_dictionary_members_that_are_assigned
    assert_names(
      <<~SOLUTION,
        let self.count = 0
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[self]
    )
  end

  def test_renames_vim9_constants
    assert_names(
      <<~SOLUTION,
        vim9script
        const limit = 10
      SOLUTION
      placeholders: %w[limit],
      unchanged: []
    )
  end

  def test_renames_vim9_functions_and_variables
    assert_names(
      <<~SOLUTION,
        vim9script
        def Total(count: number): number
          var sum = count
          return sum
        enddef
      SOLUTION
      placeholders: %w[Total count sum],
      unchanged: %w[number]
    )
  end

  def test_renames_vim9_lambda_parameters
    assert_names(
      <<~SOLUTION,
        vim9script
        var Double = (value) => value * 2
      SOLUTION
      placeholders: %w[Double value],
      unchanged: []
    )
  end

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        function! Shout(text)
          return toupper(a:text)
        endfunction
      SOLUTION
      placeholders: %w[Shout text],
      unchanged: %w[toupper]
    )
  end

  def test_keeps_vims_own_variables
    assert_names(
      <<~SOLUTION,
        let count = v:count
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[v:count]
    )
  end

  def test_keeps_the_names_of_members_that_are_read
    assert_names(
      <<~SOLUTION,
        let total = person.age
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[person age]
    )
  end
end
