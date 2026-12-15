require "test_helper"

class WasmRepresentationFoldingTest < RosettaTest
  track "wasm"

  def test_drops_unnamed_function_types
    assert_same_representation <<~SOLUTION, <<~SAME
      (module
        (type (func (param i32)))
        (func (param i32)))
    SOLUTION
      (module
        (func (param i32)))
    SAME
  end

  def test_ignores_empty_else
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $wait (param $flag i32)
        (if (local.get $flag) (then (nop)) (else)))
    SOLUTION
      (func $wait (param $flag i32)
        (if (local.get $flag) (then (nop))))
    SAME
  end

  def test_ignores_empty_then
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $wait (param $flag i32)
        (if (local.get $flag) (then) (else (nop))))
    SOLUTION
      (func $wait (param $flag i32)
        local.get $flag
        if
        else
          nop
        end)
    SAME
  end

  def test_ignores_folded_blocks_as_operands
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $total (result i32)
        (i32.add (block (result i32) (i32.const 1)) (i32.const 2)))
    SOLUTION
      (func $total (result i32)
        block (result i32)
          i32.const 1
        end
        i32.const 2
        i32.add)
    SAME
  end

  def test_ignores_folded_blocks
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $wait
        (block $done (br $done)))
    SOLUTION
      (func $wait
        block $done
          br $done
        end)
    SAME
  end

  def test_ignores_folded_ifs
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $pick (param $flag i32) (result i32)
        (if (result i32) (local.get $flag)
          (then (i32.const 1))
          (else (i32.const 2))))
    SOLUTION
      (func $pick (param $flag i32) (result i32)
        local.get $flag
        if (result i32)
          i32.const 1
        else
          i32.const 2
        end)
    SAME
  end

  def test_ignores_folded_instructions
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)))
    SOLUTION
      (func $increment (param $count i32) (result i32)
        local.get $count
        i32.const 1
        i32.add)
    SAME
  end

  def test_ignores_folded_loops
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $wait
        (loop $again (br $again)))
    SOLUTION
      (func $wait
        loop $again
          br $again
        end)
    SAME
  end

  def test_ignores_grouped_locals
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $pair (local i32) (local i32))
    SOLUTION
      (func $pair (local i32 i32))
    SAME
  end

  def test_ignores_grouped_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $pair (param i32) (param i32))
    SOLUTION
      (func $pair (param i32 i32))
    SAME
  end

  def test_ignores_grouped_results
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $pair (result i32) (result i32) (i32.const 1) (i32.const 2))
    SOLUTION
      (func $pair (result i32 i32) (i32.const 1) (i32.const 2))
    SAME
  end

  def test_ignores_ifs_without_then
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $pick (param $flag i32) (result i32)
        (if (result i32) (local.get $flag)
          (i32.const 1)
          (i32.const 2)))
    SOLUTION
      (func $pick (param $flag i32) (result i32)
        (if (result i32) (local.get $flag)
          (then (i32.const 1))
          (else (i32.const 2))))
    SAME
  end

  def test_ignores_nested_folded_instructions
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $double_plus_one (param $count i32) (result i32)
        (i32.add (i32.mul (local.get $count) (i32.const 2)) (i32.const 1)))
    SOLUTION
      (func $double_plus_one (param $count i32) (result i32)
        local.get $count
        i32.const 2
        i32.mul
        i32.const 1
        i32.add)
    SAME
  end

  def test_keeps_else_branches
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (func $wait (param $flag i32)
        (if (local.get $flag) (then (nop)) (else (nop))))
    SOLUTION
      (func $wait (param $flag i32)
        (if (local.get $flag) (then (nop))))
    DIFFERENT
  end

  def test_keeps_empty_then_apart_from_else
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (func $wait (param $flag i32)
        (if (local.get $flag) (then) (else (nop))))
    SOLUTION
      (func $wait (param $flag i32)
        (if (local.get $flag) (then (nop))))
    DIFFERENT
  end

  def test_keeps_grouped_types_in_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (func $pair (param i32 i64))
    SOLUTION
      (func $pair (param i64 i32))
    DIFFERENT
  end
end
