require "test_helper"

class RustRepresentationOrderTest < RosettaTest
  track "rust"

  def test_joins_files_in_any_order
    solution = { "src/lib.rs" => <<~LIB, "src/shop.rs" => <<~SHOP }
      pub fn wheels() -> u32 {
          4
      }
    LIB
      pub fn total(items: &[u32]) -> usize {
          items.len()
      }
    SHOP
    same = { "src/car.rs" => <<~CAR, "src/lib.rs" => <<~LIB }
      pub fn wheels() -> u32 {
          4
      }
    CAR
      pub fn total(items: &[u32]) -> usize {
          items.len()
      }
    LIB
    assert_same_representation solution, same
  end

  def test_keeps_attributes_with_their_items
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      #[derive(Debug)]
      struct Point(u32);
      struct Line(u64);
    SOLUTION
      struct Point(u32);
      #[derive(Debug)]
      struct Line(u64);
    DIFFERENT
  end

  def test_keeps_every_file_apart
    solution = { "src/lib.rs" => <<~LIB, "src/shop.rs" => <<~SHOP }
      pub fn wheels() -> u32 {
          4
      }
    LIB
      pub fn total(items: &[u32]) -> usize {
          items.len()
      }
    SHOP
    different = { "src/lib.rs" => <<~LIB, "src/shop.rs" => <<~SHOP }
      pub fn wheels() -> u32 {
          4
      }
    LIB
      pub fn total(items: &[u32]) -> usize {
          items.capacity()
      }
    SHOP
    refute_same_representation solution, different
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn run() {
          let count = 1;
          show(count);
      }
    SOLUTION
      fn run() {
          show(count);
          let count = 1;
      }
    DIFFERENT
  end

  def test_sorts_attributes_with_their_items
    assert_same_representation <<~SOLUTION, <<~SAME
      #[derive(Debug)]
      struct Point(u32);

      fn count() -> u32 {
          1
      }
    SOLUTION
      fn count() -> u32 {
          1
      }

      #[derive(Debug)]
      struct Point(u32);
    SAME
  end

  def test_sorts_items_in_a_file
    assert_same_representation <<~SOLUTION, <<~SAME
      struct Point(u32);

      fn count() -> u32 {
          1
      }
    SOLUTION
      fn count() -> u32 {
          1
      }

      struct Point(u32);
    SAME
  end

  def test_sorts_items_in_a_module
    assert_same_representation <<~SOLUTION, <<~SAME
      mod shapes {
          pub fn area() -> u32 {
              1
          }
          pub fn name() -> String {
              String::new()
          }
      }
    SOLUTION
      mod shapes {
          pub fn name() -> String {
              String::new()
          }
          pub fn area() -> u32 {
              1
          }
      }
    SAME
  end

  def test_sorts_items_in_a_trait
    assert_same_representation <<~SOLUTION, <<~SAME
      trait Shape {
          fn area(&self) -> u32;
          fn name(&self) -> String;
      }
    SOLUTION
      trait Shape {
          fn name(&self) -> String;
          fn area(&self) -> u32;
      }
    SAME
  end

  def test_sorts_items_in_an_impl
    assert_same_representation <<~SOLUTION, <<~SAME
      struct Point;

      impl Point {
          fn second(&self) -> u32 {
              1
          }
          fn first(&self) {}
      }
    SOLUTION
      struct Point;

      impl Point {
          fn first(&self) {}
          fn second(&self) -> u32 {
              1
          }
      }
    SAME
  end

  def test_sorts_without_looking_at_names
    assert_same_representation <<~SOLUTION, <<~SAME
      struct Point;

      impl Point {
          fn first() -> u8 {
              1
          }
          fn second() -> u8 {
              2
          }
      }
    SOLUTION
      struct Point;

      impl Point {
          fn y() -> u8 {
              2
          }
          fn z() -> u8 {
              1
          }
      }
    SAME
  end
end
