require "test_helper"

class WasmRepresentationExportsTest < RosettaTest
  track "wasm"

  def test_ignores_inline_exports
    assert_same_representation <<~SOLUTION, <<~SAME
      (module
        (func $increment (export "increment") (param $count i32) (result i32)
          (local.get $count)))
    SOLUTION
      (module
        (func $increment (param $count i32) (result i32)
          (local.get $count))
        (export "increment" (func $increment)))
    SAME
  end

  def test_ignores_memory_exports
    assert_same_representation <<~SOLUTION, <<~SAME
      (module
        (memory (export "memory") 1))
    SOLUTION
      (module
        (memory 1)
        (export "memory" (memory 0)))
    SAME
  end

  def test_keeps_export_names_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (func (export "increment"))
    SOLUTION
      (func (export "add_one"))
    DIFFERENT
  end

  def test_keeps_exported_functions_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (module
        (func $first (param i32))
        (func $second (param i64))
        (export "run" (func $first)))
    SOLUTION
      (module
        (func $first (param i32))
        (func $second (param i64))
        (export "run" (func $second)))
    DIFFERENT
  end

  def test_keeps_import_names_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (module
        (import "env" "log" (func $log (param i32))))
    SOLUTION
      (module
        (import "env" "print" (func $log (param i32))))
    DIFFERENT
  end

  def test_keeps_imports
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (module
        (import "env" "memory" (memory 1))
        (func $run))
    SOLUTION
      (module
        (func $run))
    DIFFERENT
  end

  def test_ignores_exports_by_number
    assert_same_representation <<~SOLUTION, <<~SAME
      (module
        (func (export "increment")))
    SOLUTION
      (module
        (func)
        (export "increment" (func 0)))
    SAME
  end
end
