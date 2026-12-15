require "test_helper"

class WasmRepresentationNumbersTest < RosettaTest
  track "wasm"

  def test_ignores_digit_separators_in_memory_offsets
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $read (param $address i32) (result i32)
        (i32.load offset=1_000 (local.get $address)))
    SOLUTION
      (func $read (param $address i32) (result i32)
        (i32.load offset=1000 (local.get $address)))
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $limit (result i32) (i32.const 1_000))
    SOLUTION
      (func $limit (result i32) (i32.const 1000))
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $rate (result f64) (f64.const 1e3))
    SOLUTION
      (func $rate (result f64) (f64.const 1000.0))
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $limit (result i32) (i32.const 0x1F))
    SOLUTION
      (func $limit (result i32) (i32.const 31))
    SAME
  end

  def test_ignores_plus_signs
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $limit (result i32) (i32.const +5))
    SOLUTION
      (func $limit (result i32) (i32.const 5))
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $half (result f64) (f64.const 1.50))
    SOLUTION
      (func $half (result f64) (f64.const 1.5))
    SAME
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (func $limit (result i32) (i32.const 4294967295))
    SOLUTION
      (func $limit (result i32) (i32.const 4294967294))
    DIFFERENT
  end

  def test_keeps_types_of_constants_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (func $one (result i32) (i32.const 1))
    SOLUTION
      (func $one (result i64) (i64.const 1))
    DIFFERENT
  end

  def test_treats_integers_as_floats
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $one (result f32) (f32.const 1))
    SOLUTION
      (func $one (result f32) (f32.const 1.0))
    SAME
  end

  def test_treats_large_integers_as_negative
    assert_same_representation <<~SOLUTION, <<~SAME
      (func $all_bits (result i32) (i32.const 4294967295))
    SOLUTION
      (func $all_bits (result i32) (i32.const -1))
    SAME
  end
end
