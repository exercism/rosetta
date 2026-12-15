require "test_helper"

class WasmRepresentationNamesTest < RosettaTest
  track "wasm"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      (module
        (func $increment (param $count i32) (result i32)
          (i32.add (local.get $count) (i32.const 1))))
    SOLUTION
      (module
        (func $next (param $number i32) (result i32)
          (i32.add (local.get $number) (i32.const 1))))
    SAME
  end

  def test_keeps_export_and_import_names
    assert_names(
      <<~SOLUTION,
        (module
          (import "env" "log" (func $print (param i32)))
          (func $run (export "run") (call $print (i32.const 1))))
      SOLUTION
      placeholders: %w[print run],
      unchanged: %w[env log]
    )
  end

  def test_renames_block_labels
    assert_names(
      <<~SOLUTION,
        (func $wait
          (block $done (br $done)))
      SOLUTION
      placeholders: %w[wait done],
      unchanged: %w[block br]
    )
  end

  def test_renames_data_segments
    assert_names(
      <<~SOLUTION,
        (module
          (data $greeting (i32.const 0) "hi"))
      SOLUTION
      placeholders: %w[greeting],
      unchanged: %w[data]
    )
  end

  def test_renames_element_segments
    assert_names(
      <<~SOLUTION,
        (module
          (func $run)
          (elem $handlers func $run))
      SOLUTION
      placeholders: %w[run handlers],
      unchanged: %w[elem func]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        (module
          (func $is_leap (result i32) (i32.const 1))
          (func $run (result i32) (call $is_leap)))
      SOLUTION
      placeholders: %w[is_leap run],
      unchanged: %w[call]
    )
  end

  def test_renames_globals
    assert_names(
      <<~SOLUTION,
        (module
          (global $count (mut i32) (i32.const 0))
          (func $reset (global.set $count (i32.const 0))))
      SOLUTION
      placeholders: %w[count reset],
      unchanged: %w[global.set]
    )
  end

  def test_renames_if_labels
    assert_names(
      <<~SOLUTION,
        (func $wait (param $flag i32)
          (if $check (local.get $flag) (then (br $check))))
      SOLUTION
      placeholders: %w[wait flag check],
      unchanged: %w[if br]
    )
  end

  def test_renames_imported_names
    assert_names(
      <<~SOLUTION,
        (module
          (import "env" "log" (func $log (param i32)))
          (func $run (call $log (i32.const 1))))
      SOLUTION
      placeholders: %w[log run],
      unchanged: %w[import call]
    )
  end

  def test_renames_locals
    assert_names(
      <<~SOLUTION,
        (func $increment (result i32) (local $total i32)
          (local.set $total (i32.const 1))
          (local.get $total))
      SOLUTION
      placeholders: %w[increment total],
      unchanged: %w[local.set local.get]
    )
  end

  def test_renames_loop_labels
    assert_names(
      <<~SOLUTION,
        (func $wait
          (loop $again (br $again)))
      SOLUTION
      placeholders: %w[wait again],
      unchanged: %w[loop br]
    )
  end

  def test_renames_memories
    assert_names(
      <<~SOLUTION,
        (module
          (memory $buffer 1)
          (func $read (param $address i32) (result i32)
            (i32.load (local.get $address))))
      SOLUTION
      placeholders: %w[buffer read address],
      unchanged: %w[memory i32.load]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        (module $counter
          (func $increment))
      SOLUTION
      placeholders: %w[counter increment],
      unchanged: %w[module func]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        (func $increment (param $count i32) (result i32)
          (i32.add (local.get $count) (i32.const 1)))
      SOLUTION
      placeholders: %w[increment count],
      unchanged: %w[param i32.add]
    )
  end

  def test_renames_struct_fields
    assert_names(
      <<~SOLUTION,
        (module
          (type $point (struct (field $across i32))))
      SOLUTION
      placeholders: %w[point across],
      unchanged: %w[struct field]
    )
  end

  def test_renames_tables
    assert_names(
      <<~SOLUTION,
        (module
          (table $handlers 2 funcref))
      SOLUTION
      placeholders: %w[handlers],
      unchanged: %w[table funcref]
    )
  end

  def test_renames_tags
    assert_names(
      <<~SOLUTION,
        (module
          (tag $failure (param i32)))
      SOLUTION
      placeholders: %w[failure],
      unchanged: %w[tag param]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        (module
          (type $callback (func (param i32)))
          (func $run (type $callback)))
      SOLUTION
      placeholders: %w[callback run],
      unchanged: %w[type param]
    )
  end
end
