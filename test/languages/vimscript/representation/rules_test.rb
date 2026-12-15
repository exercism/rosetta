require "test_helper"

class VimscriptRepresentationRulesTest < RosettaTest
  track "vimscript"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      let count = (
    SOLUTION
  end

  def test_ignores_abbreviated_commands
    assert_same_representation <<~SOLUTION, <<~SAME
      fun! Greet(name)
        retu a:name
      endf
    SOLUTION
      function! Greet(name)
        return a:name
      endfunction
    SAME
  end

  def test_ignores_global_scope_on_function_names
    assert_same_representation <<~SOLUTION, <<~SAME
      function! g:Respond()
      endfunction
      call g:Respond()
    SOLUTION
      function! Respond()
      endfunction
      call Respond()
    SAME
  end

  def test_ignores_global_scope_outside_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      let g:limit = 10
    SOLUTION
      let limit = 10
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      function! Add(left, right) abort
        return a:left + a:right
      endfunction
    SOLUTION
      function! Add(left, right) abort

            return a:left + a:right

      endfunction
    SAME
  end

  def test_ignores_line_continuations
    assert_same_representation <<~'SOLUTION', <<~SAME
      let greeting = 'Hello, '
            \ .. 'World'
    SOLUTION
      let greeting = 'Hello, ' .. 'World'
    SAME
  end

  def test_ignores_local_scope_in_a_function
    assert_same_representation <<~SOLUTION, <<~SAME
      function! Total(items) abort
        let l:sum = len(a:items)
        return l:sum
      endfunction
    SOLUTION
      function! Total(items) abort
        let sum = len(a:items)
        return sum
      endfunction
    SAME
  end

  def test_keeps_abort_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function! Show() abort
      endfunction
    SOLUTION
      function! Show()
      endfunction
    DIFFERENT
  end

  def test_keeps_argument_scope
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function! Show(text)
        return a:text
      endfunction
    SOLUTION
      function! Show(text)
        return text
      endfunction
    DIFFERENT
  end

  def test_keeps_bang_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function! Show()
      endfunction
    SOLUTION
      function Show()
      endfunction
    DIFFERENT
  end

  def test_keeps_def_apart_from_function
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function! Show()
        return 1
      endfunction
    SOLUTION
      def g:Show()
        return 1
      enddef
    DIFFERENT
  end

  def test_keeps_extra_arguments_apart_from_their_list
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function! Show(...)
        return a:0
      endfunction
    SOLUTION
      function! Show(...)
        return a:000
      endfunction
    DIFFERENT
  end

  def test_keeps_global_scope_inside_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function! Show()
        let g:limit = 1
      endfunction
    SOLUTION
      function! Show()
        let limit = 1
      endfunction
    DIFFERENT
  end

  def test_keeps_local_scope_on_names_that_vim_owns
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function! Show()
        let l:count = 1
      endfunction
    SOLUTION
      function! Show()
        let count = 1
      endfunction
    DIFFERENT
  end

  def test_keeps_script_scope
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let s:count = 1
    SOLUTION
      let count = 1
    DIFFERENT
  end

  def test_keeps_the_parts_of_vim9_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      vim9script
      var items: list<number> = []
    SOLUTION
      vim9script
      var items: list<string> = []
    DIFFERENT
  end

  def test_keeps_vim9_lambda_return_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      vim9script
      var Show = (count: number) => count
    SOLUTION
      vim9script
      var Show = (count): number => count
    DIFFERENT
  end

  def test_keeps_vim9_typed_variables_apart_from_untyped
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      vim9script
      var count: number = 1
    SOLUTION
      vim9script
      var count = 1
    DIFFERENT
  end

  def test_keeps_vim9_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      vim9script
      def Show(count: number): number
        return count
      enddef
    SOLUTION
      vim9script
      def Show(count: string): number
        return count
      enddef
    DIFFERENT
  end

  def test_ignores_bars_between_commands
    assert_same_representation <<~SOLUTION, <<~SAME
      function! Check(count) abort
        if a:count | return 1 | endif
      endfunction
    SOLUTION
      function! Check(count) abort
        if a:count
          return 1
        endif
      endfunction
    SAME
  end

  def test_keeps_rest_targets_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let [first; rest] = items
    SOLUTION
      let [first, rest] = items
    DIFFERENT
  end

  def test_ignores_one_dot_in_assignment
    assert_same_representation <<~SOLUTION, <<~SAME
      let greeting .= name
    SOLUTION
      let greeting ..= name
    SAME
  end

  def test_keeps_adding_to_a_variable_apart_from_assigning
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let count += 1
    SOLUTION
      let count = 1
    DIFFERENT
  end
end
