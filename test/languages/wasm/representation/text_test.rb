require "test_helper"

class WasmRepresentationTextTest < RosettaTest
  track "wasm"

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      ;; Adds one
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)) ;; the next number
        (; done ;))
    SOLUTION
      (func $increment (param $count i32) (result i32)
        (i32.add (local.get $count) (i32.const 1)))
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      (data (i32.const 0) "a\0a")
    SOLUTION
      (data (i32.const 0) "a\n")
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      (data (i32.const 0) "\u{41}")
    SOLUTION
      (data (i32.const 0) "A")
    SAME
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (data (i32.const 0) "hello")
    SOLUTION
      (data (i32.const 0) "world")
    DIFFERENT
  end
end
