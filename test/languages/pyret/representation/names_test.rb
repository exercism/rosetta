require "test_helper"

class PyretRepresentationNamesTest < RosettaTest
  track "pyret"

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        fun double(number):
          number * 2
        end
      SOLUTION
      placeholders: %w[double number],
      unchanged: []
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        fun double(number):
          number * 2
        end
      SOLUTION
      placeholders: %w[double number],
      unchanged: []
    )
  end

  def test_renames_shadowing_parameters
    assert_names(
      <<~SOLUTION,
        fun double(shadow number):
          number * 2
        end
      SOLUTION
      placeholders: %w[double number],
      unchanged: []
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        doubled = map(lam(number): number * 2 end, items)
      SOLUTION
      placeholders: %w[doubled number],
      unchanged: %w[map items]
    )
  end

  def test_renames_bound_names
    assert_names(
      <<~SOLUTION,
        fun double(number):
          result = number * 2
          result
        end
      SOLUTION
      placeholders: %w[double number result],
      unchanged: []
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        fun count(items):
          var total = 0
          total := total + 1
          total
        end
      SOLUTION
      placeholders: %w[count items total],
      unchanged: []
    )
  end

  def test_renames_recursive_bindings
    assert_names(
      <<~SOLUTION,
        rec factorial = lam(number):
          if number == 0: 1 else: number * factorial(number - 1) end
        end
      SOLUTION
      placeholders: %w[factorial number],
      unchanged: []
    )
  end

  def test_renames_tuple_bindings
    assert_names(
      <<~SOLUTION,
        {left; right} = pair
        left + right
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[pair]
    )
  end

  def test_renames_names_of_whole_tuples
    assert_names(
      <<~SOLUTION,
        {left; right} as pair = items
        pair
      SOLUTION
      placeholders: %w[left right pair],
      unchanged: %w[items]
    )
  end

  def test_renames_cases_bindings
    assert_names(
      <<~SOLUTION,
        fun total(items):
          cases (List) items:
            | empty => 0
            | link(first, rest) => first + total(rest)
          end
        end
      SOLUTION
      placeholders: %w[total items first rest],
      unchanged: %w[empty link]
    )
  end

  def test_renames_for_bindings
    assert_names(
      <<~SOLUTION,
        fun double-all(numbers):
          for map(number from numbers):
            number * 2
          end
        end
      SOLUTION
      placeholders: %w[double-all numbers number],
      unchanged: %w[map]
    )
  end

  def test_renames_data_types
    assert_names(
      <<~SOLUTION,
        data Shape:
          | circle
        end
      SOLUTION
      placeholders: %w[Shape circle],
      unchanged: []
    )
  end

  def test_renames_data_variants
    assert_names(
      <<~SOLUTION,
        data Shape:
          | circle
          | square
        end
      SOLUTION
      placeholders: %w[Shape circle square],
      unchanged: []
    )
  end

  def test_renames_variant_fields
    assert_names(
      <<~SOLUTION,
        data Shape:
          | circle(radius :: Number)
        end
      SOLUTION
      placeholders: %w[Shape circle radius],
      unchanged: %w[Number]
    )
  end

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        type Point = {x :: Number, y :: Number}
      SOLUTION
      placeholders: %w[Point],
      unchanged: %w[Number]
    )
  end

  def test_renames_type_parameters
    assert_names(
      <<~SOLUTION,
        fun head<A>(items :: List<A>) -> A:
          items.first
        end
      SOLUTION
      placeholders: %w[head A items],
      unchanged: %w[List first]
    )
  end

  def test_renames_newtypes
    assert_names(
      <<~SOLUTION,
        newtype Box as BoxT
      SOLUTION
      placeholders: %w[Box BoxT],
      unchanged: []
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        counter = {
          count: 0,
          method increase(self): self.count + 1 end
        }
      SOLUTION
      placeholders: %w[counter count increase self],
      unchanged: []
    )
  end

  def test_renames_object_keys
    assert_names(
      <<~SOLUTION,
        counter = { count: 0 }
      SOLUTION
      placeholders: %w[counter count],
      unchanged: []
    )
  end

  def test_renames_table_columns
    assert_names(
      <<~SOLUTION,
        people = table: name, age
          row: "Rex", 3
        end
      SOLUTION
      placeholders: %w[people name age],
      unchanged: []
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        fun total(items):
          num-modulo(items, 4)
        end
      SOLUTION
      placeholders: %w[total items],
      unchanged: %w[num-modulo]
    )
  end

  def test_keeps_names_from_imports
    assert_names(
      <<~SOLUTION,
        import lists as L
        fun total(items):
          L.map(items)
        end
      SOLUTION
      placeholders: %w[total items],
      unchanged: %w[map]
    )
  end

  def test_keeps_built_in_types
    assert_names(
      <<~SOLUTION,
        fun double(number :: Number) -> Number:
          number * 2
        end
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[Number]
    )
  end

  def test_keeps_reactor_keys
    assert_names(
      <<~SOLUTION,
        game = reactor:
          init: 0,
          on-tick: tick
        end
      SOLUTION
      placeholders: %w[game],
      unchanged: %w[init on-tick]
    )
  end
end
