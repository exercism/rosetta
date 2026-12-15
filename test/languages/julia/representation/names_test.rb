require "test_helper"

class JuliaRepresentationNamesTest < RosettaTest
  track "julia"

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        total = sum(items)
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[sum]
    )
  end

  def test_keeps_library_names_after_a_dot
    assert_names(
      <<~SOLUTION,
        text = Base.string(items)
      SOLUTION
      placeholders: %w[text],
      unchanged: %w[Base string]
    )
  end

  def test_keeps_names_of_library_keyword_arguments
    assert_names(
      <<~SOLUTION,
        sorted = sort(items, by = length, rev = true)
      SOLUTION
      placeholders: %w[sorted],
      unchanged: %w[sort by rev]
    )
  end

  def test_keeps_qualified_method_names
    assert_names(
      <<~SOLUTION,
        Base.isless(left::Point, right::Point) = left.row < right.row
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[Base isless]
    )
  end

  def test_renames_abstract_types
    assert_names(
      <<~SOLUTION,
        abstract type Shape end
      SOLUTION
      placeholders: %w[Shape],
      unchanged: %w[]
    )
  end

  def test_renames_anonymous_function_parameters
    assert_names(
      <<~SOLUTION,
        double = function (number)
            number * 2
        end
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[]
    )
  end

  def test_renames_arrow_function_parameters_in_brackets
    assert_names(
      <<~SOLUTION,
        sums = map((left, right) -> left + right, pairs)
      SOLUTION
      placeholders: %w[sums left right],
      unchanged: %w[]
    )
  end

  def test_renames_arrow_function_parameters
    assert_names(
      <<~SOLUTION,
        doubled = map(item -> item * 2, items)
      SOLUTION
      placeholders: %w[doubled item],
      unchanged: %w[]
    )
  end

  def test_renames_caught_errors
    assert_names(
      <<~SOLUTION,
        try
            run()
        catch error
            println(error)
        end
      SOLUTION
      placeholders: %w[error],
      unchanged: %w[println]
    )
  end

  def test_renames_comprehension_variables
    assert_names(
      <<~SOLUTION,
        doubled = [item * 2 for item in items]
      SOLUTION
      placeholders: %w[doubled item],
      unchanged: %w[]
    )
  end

  def test_renames_do_block_parameters
    assert_names(
      <<~SOLUTION,
        doubled = map(items) do item
            item * 2
        end
      SOLUTION
      placeholders: %w[doubled item],
      unchanged: %w[]
    )
  end

  def test_renames_fields
    assert_names(
      <<~SOLUTION,
        struct Point
            row::Int
            column
        end
      SOLUTION
      placeholders: %w[Point row column],
      unchanged: %w[]
    )
  end

  def test_renames_functions_with_return_types
    assert_names(
      <<~SOLUTION,
        add(left, right)::Int = left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[]
    )
  end

  def test_renames_functions_with_where_clauses
    assert_names(
      <<~SOLUTION,
        first_item(items::Vector{T}) where T = items[1]
      SOLUTION
      placeholders: %w[first_item items T],
      unchanged: %w[]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        function add(left, right)
            left + right
        end
        total = add(1, 2)
      SOLUTION
      placeholders: %w[add left right total],
      unchanged: %w[]
    )
  end

  def test_renames_global_variables
    assert_names(
      <<~SOLUTION,
        global count
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_keyword_parameters
    assert_names(
      <<~SOLUTION,
        greet(; name = "you") = name
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_let_variables
    assert_names(
      <<~SOLUTION,
        let count = 1, total
        end
      SOLUTION
      placeholders: %w[count total],
      unchanged: %w[]
    )
  end

  def test_renames_local_variables
    assert_names(
      <<~SOLUTION,
        local count
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables_in_tuples
    assert_names(
      <<~SOLUTION,
        for (index, item) in pairs(items) end
      SOLUTION
      placeholders: %w[index item],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for item in items
            println(item)
        end
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[]
    )
  end

  def test_renames_macros
    assert_names(
      <<~SOLUTION,
        macro twice(body)
            body
        end
        @twice 1
      SOLUTION
      placeholders: %w[twice body],
      unchanged: %w[]
    )
  end

  def test_renames_methods_added_to_library_functions
    assert_names(
      <<~SOLUTION,
        import Base: show
        show(io::IO, point::Point) = print(io, point.row)
      SOLUTION
      placeholders: %w[show io point],
      unchanged: %w[]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        module Maths
            double(number) = number * 2
        end
        Maths.double(2)
      SOLUTION
      placeholders: %w[Maths double number],
      unchanged: %w[]
    )
  end

  def test_renames_one_line_functions
    assert_names(
      <<~SOLUTION,
        add(left, right) = left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[]
    )
  end

  def test_renames_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        greet(name = "you") = name
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        greet(name) = name
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_parent_types
    assert_names(
      <<~SOLUTION,
        abstract type Shape end
        struct Circle <: Shape end
      SOLUTION
      placeholders: %w[Shape Circle],
      unchanged: %w[]
    )
  end

  def test_renames_primitive_types
    assert_names(
      <<~SOLUTION,
        primitive type Digit 8 end
      SOLUTION
      placeholders: %w[Digit],
      unchanged: %w[]
    )
  end

  def test_renames_splat_parameters
    assert_names(
      <<~SOLUTION,
        total(numbers...) = sum(numbers)
      SOLUTION
      placeholders: %w[total numbers],
      unchanged: %w[]
    )
  end

  def test_renames_splat_variables
    assert_names(
      <<~SOLUTION,
        head, tail... = items
      SOLUTION
      placeholders: %w[head tail],
      unchanged: %w[]
    )
  end

  def test_renames_type_parameters
    assert_names(
      <<~SOLUTION,
        struct Box{T <: Real}
            content::T
        end
      SOLUTION
      placeholders: %w[Box T content],
      unchanged: %w[]
    )
  end

  def test_renames_typed_parameters
    assert_names(
      <<~SOLUTION,
        greet(name::String) = name
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_typed_variables
    assert_names(
      <<~SOLUTION,
        count::Int = 0
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        struct Point
            row::Int
        end
        origin = Point(0)
      SOLUTION
      placeholders: %w[Point row origin],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_brackets
    assert_names(
      <<~SOLUTION,
        (left, right) = pair
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_tuples
    assert_names(
      <<~SOLUTION,
        left, right = pair
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[]
    )
  end

  def test_renames_variables_that_change
    assert_names(
      <<~SOLUTION,
        count = 0
        count += 1
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        count = 1
        total = count
      SOLUTION
      placeholders: %w[count total],
      unchanged: %w[]
    )
  end
end
