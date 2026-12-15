require "test_helper"

class ElixirGeneralAnalysisTest < RosettaTest
  track "elixir"

  def test_allows_anonymous_function_that_calls_a_variable
    assert_comments [], <<~SOLUTION
      defmodule Greeter do
        def apply_to_all(names, fun), do: Enum.map(names, fn name -> fun.(name) end)
      end
    SOLUTION
  end

  def test_allows_anonymous_function_with_extra_arguments
    assert_comments [], <<~'SOLUTION'
      defmodule Greeter do
        def shout(names), do: Enum.map(names, fn name -> greet(name, "!") end)
        defp greet(name, ending), do: "Hello, #{name}#{ending}"
      end
    SOLUTION
  end

  def test_allows_assignment_before_last_line
    assert_comments [], <<~'SOLUTION'
      defmodule Greeter do
        def greet(name) do
          greeting = "Hello, #{name}!"
          greeting
        end
      end
    SOLUTION
  end

  def test_allows_attribute_name_in_snake_case
    assert_comments [], <<~SOLUTION
      defmodule Greeter do
        @max_length 10
        def max_length, do: @max_length
      end
    SOLUTION
  end

  def test_allows_doc_then_spec_then_clauses
    assert_comments [], <<~SOLUTION
      defmodule Greeter do
        @doc "Greets someone"
        @spec greet(String.t()) :: String.t()
        def greet(nil), do: "Hello"
        def greet(name), do: name
      end
    SOLUTION
  end

  def test_allows_io_puts
    assert_comments [], <<~SOLUTION
      defmodule Greeter do
        def greet(name), do: IO.puts(name)
      end
    SOLUTION
  end

  def test_allows_prepending_with_a_pipe
    assert_comments [], <<~SOLUTION
      defmodule Greeter do
        def add(name, names), do: [name | names]
      end
    SOLUTION
  end

  def test_allows_raising_other_errors
    assert_comments [], <<~SOLUTION
      defmodule Greeter do
        def greet(_), do: raise(ArgumentError)
      end
    SOLUTION
  end

  def test_allows_rand_module
    assert_comments [], <<~SOLUTION
      defmodule Greeter do
        def roll, do: :rand.uniform(6)
      end
    SOLUTION
  end

  def test_allows_todo_in_a_string
    assert_comments [], <<~SOLUTION
      defmodule Greeter do
        def reminder, do: "Ding! # TODO"
      end
    SOLUTION
  end

  def test_allows_unless_without_else
    assert_comments [], <<~SOLUTION
      defmodule Greeter do
        def greet(name) do
          unless name do
            "Hello!"
          end
        end
      end
    SOLUTION
  end

  def test_allows_usual_boolean_names
    assert_comments [], <<~SOLUTION
      defmodule Greeter do
        defguard is_polite(level) when level > 0
        def polite?(greeting), do: greeting == "Hello"
      end
    SOLUTION
  end

  def test_allows_variable_name_in_snake_case
    assert_comments [], <<~SOLUTION
      defmodule Greeter do
        def greet(first_name), do: first_name
      end
    SOLUTION
  end

  def test_anonymous_function_that_could_be_a_capture
    expected = [
      [
        "elixir.solution.use_function_capture (informative)",
        { expected: "&String.upcase/1", actual: "fn name -> String.upcase(name) end" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      defmodule Greeter do
        def shout(names), do: Enum.map(names, fn name -> String.upcase(name) end)
      end
    SOLUTION
  end

  def test_assigns_on_last_line
    assert_comments ["elixir.solution.last_line_assignment (informative)"], <<~'SOLUTION'
      defmodule Greeter do
        def greet(name) do
          greeting = "Hello, #{name}!"
        end
      end
    SOLUTION
  end

  def test_attribute_name_in_camel_case
    expected = [
      ["elixir.solution.module_attribute_name_snake_case (actionable)", { expected: "max_length", actual: "maxLength" }]
    ]
    assert_comments expected, <<~SOLUTION
      defmodule Greeter do
        @maxLength 10
        def max_length, do: @maxLength
      end
    SOLUTION
  end

  def test_capture_with_arguments_that_could_be_shorter
    expected = [
      ["elixir.solution.use_function_capture (informative)", { expected: "&add/2", actual: "&add(&1, &2)" }]
    ]
    assert_comments expected, <<~SOLUTION
      defmodule Greeter do
        def total(numbers), do: Enum.reduce(numbers, 0, &add(&1, &2))
        defp add(left, right), do: left + right
      end
    SOLUTION
  end

  def test_doc_between_clauses
    assert_comments ["elixir.solution.function_annotation_order (informative)"], <<~SOLUTION
      defmodule Greeter do
        def greet(nil), do: "Hello"
        @doc "Greets someone"
        def greet(name), do: name
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      defmodule Greeter do
        def greet(name), do: "Hello, #{name}!"
      end
    SOLUTION
  end

  def test_function_name_in_camel_case
    expected = [
      ["elixir.solution.function_name_snake_case (actionable)", { expected: "greet_all?", actual: "greetAll?" }]
    ]
    assert_comments expected, <<~SOLUTION
      defmodule Greeter do
        def greetAll?(names), do: names
      end
    SOLUTION
  end

  def test_function_name_starts_with_is
    assert_comments [["elixir.solution.def_with_is (actionable)", { expected: "def polite?", actual: "def is_polite?" }]], <<~SOLUTION
      defmodule Greeter do
        def is_polite?(greeting), do: greeting == "Hello"
      end
    SOLUTION
  end

  def test_guard_name_ends_with_question_mark
    expected = [
      ["elixir.solution.defguard_with_question_mark (actionable)", { expected: "defguard is_polite", actual: "defguard polite?" }]
    ]
    assert_comments expected, <<~SOLUTION
      defmodule Greeter do
        defguard polite?(level) when level > 0
      end
    SOLUTION
  end

  def test_indents_with_tabs
    assert_comments ["elixir.solution.indentation (informative)"], <<~SOLUTION
      defmodule Greeter do
      	def greet(name), do: name
      end
    SOLUTION
  end

  def test_leaves_in_boilerplate_comment
    assert_comments ["elixir.solution.boilerplate_comment (actionable)"], <<~SOLUTION
      defmodule Greeter do
        # Please implement the greet/1 function
        def greet(name), do: name
      end
    SOLUTION
  end

  def test_leaves_in_dbg
    assert_comments ["elixir.solution.debug_functions (informative)"], <<~SOLUTION
      defmodule Greeter do
        def greet(name), do: name |> dbg()
      end
    SOLUTION
  end

  def test_leaves_in_io_inspect
    assert_comments ["elixir.solution.debug_functions (informative)"], <<~SOLUTION
      defmodule Greeter do
        def greet(name), do: IO.inspect(name)
      end
    SOLUTION
  end

  def test_leaves_in_todo_comment
    assert_comments ["elixir.solution.todo_comment (informative)"], <<~SOLUTION
      defmodule Greeter do
        # TODO: tidy this
        def greet(name), do: name
      end
    SOLUTION
  end

  def test_macro_name_has_is_and_question_mark
    expected = [
      [
        "elixir.solution.defmacro_with_is_and_question_mark (actionable)",
        { actual: "defmacro is_polite?", option1: "defmacro polite?", option2: "defmacro is_polite" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      defmodule Greeter do
        defmacro is_polite?(greeting), do: greeting
      end
    SOLUTION
  end

  def test_module_name_with_underscore
    expected = [
      ["elixir.solution.module_pascal_case (actionable)", { expected: "Greeter.PoliteGreeter", actual: "Greeter.Polite_greeter" }]
    ]
    assert_comments expected, <<~SOLUTION
      defmodule Greeter.Polite_greeter do
      end
    SOLUTION
  end

  def test_prepends_with_concatenation
    assert_comments ["elixir.solution.list_prepend_head (informative)"], <<~SOLUTION
      defmodule Greeter do
        def add(name, names), do: [name] ++ names
      end
    SOLUTION
  end

  def test_raises_function_clause_error_struct
    assert_comments ["elixir.solution.raise_fn_clause_error (actionable)"], <<~SOLUTION
      defmodule Greeter do
        def greet(_), do: raise(%FunctionClauseError{})
      end
    SOLUTION
  end

  def test_raises_function_clause_error
    assert_comments ["elixir.solution.raise_fn_clause_error (actionable)"], <<~SOLUTION
      defmodule Greeter do
        def greet(_), do: raise(FunctionClauseError)
      end
    SOLUTION
  end

  def test_spec_before_doc
    assert_comments ["elixir.solution.function_annotation_order (informative)"], <<~SOLUTION
      defmodule Greeter do
        @spec greet(String.t()) :: String.t()
        @doc "Greets someone"
        def greet(name), do: name
      end
    SOLUTION
  end

  def test_unless_with_else
    assert_comments ["elixir.solution.unless_with_else (informative)"], <<~'SOLUTION'
      defmodule Greeter do
        def greet(name) do
          unless name do
            "Hello!"
          else
            "Hello, #{name}!"
          end
        end
      end
    SOLUTION
  end

  def test_uses_deprecated_random_module
    assert_comments ["elixir.solution.deprecated_random_module (actionable)"], <<~SOLUTION
      defmodule Greeter do
        def roll, do: :random.uniform(6)
      end
    SOLUTION
  end

  def test_uses_rescue
    assert_comments ["elixir.solution.no_rescue (essential)"], <<~SOLUTION
      defmodule Greeter do
        def parse(text) do
          String.to_integer(text)
        rescue
          _ -> 0
        end
      end
    SOLUTION
  end

  def test_variable_name_in_camel_case
    expected = [
      ["elixir.solution.variable_name_snake_case (actionable)", { expected: "first_name", actual: "firstName" }]
    ]
    assert_comments expected, <<~SOLUTION
      defmodule Greeter do
        def greet(firstName), do: firstName
      end
    SOLUTION
  end
end
