require "test_helper"

class WasmRepresentationRulesTest < RosettaTest
  track "wasm"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION.chomp
      (module (func
    SOLUTION
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)))
    SOLUTION
      (func $increment
      (param $count i32)(result i32)

         (i32.add   (local.get $count)(i32.const 1)))
    SAME
  end

  def test_ignores_the_module_around_a_file
    assert_same_representation <<~SOLUTION, <<~SAME
      (module
        (func $increment (export "increment")))
    SOLUTION
      (func $increment (export "increment"))
    SAME
  end

  def test_ignores_the_offset_of_a_data_segment
    assert_same_representation <<~SOLUTION, <<~SAME
      (data (offset (i32.const 0)) "hi")
    SOLUTION
      (data (i32.const 0) "hi")
    SAME
  end

  def test_joins_files_in_any_order
    solution = { "decrement.wat" => <<~DECREMENT, "increment.wat" => <<~INCREMENT }
      (func $decrement (param $count i32) (result i32)
        (i32.sub (local.get $count) (i32.const 1)))
    DECREMENT
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)))
    INCREMENT
    same = { "first.wat" => <<~FIRST, "second.wat" => <<~SECOND }
      (func $decrement (param $count i32) (result i32)
        (i32.sub (local.get $count) (i32.const 1)))
    FIRST
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)))
    SECOND
    assert_same_representation solution, same
  end

  def test_keeps_instructions_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (func $step (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)))
    SOLUTION
      (func $step (param $count i32) (result i32)
        (i32.sub (local.get $count) (i32.const 1)))
    DIFFERENT
  end

  def test_keeps_named_function_types
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (module
        (type $callback (func (param i32)))
        (func (param i32)))
    SOLUTION
      (module
        (func (param i32)))
    DIFFERENT
  end

  def test_keeps_named_modules
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (module $counter
        (func $increment (export "increment")))
    SOLUTION
      (func $increment (export "increment"))
    DIFFERENT
  end

  def test_keeps_parameters_apart_from_locals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (func $step (param $count i32) (result i32)
        (local.get $count))
    SOLUTION
      (func $step (result i32) (local $count i32)
        (local.get $count))
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (func $decrement (param $count i32) (result i32)
        (i32.sub (local.get $count) (i32.const 1)))
    SOLUTION
      (func $decrement (param $count i32) (result i32)
        (i32.sub (i32.const 1) (local.get $count)))
    DIFFERENT
  end

  def test_keeps_function_types_used_by_number
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (module
        (type (func (param i32)))
        (func (type 0)))
    SOLUTION
      (module
        (func (type 0)))
    DIFFERENT
  end
end
