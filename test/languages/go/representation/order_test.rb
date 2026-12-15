require "test_helper"

class GoRepresentationOrderTest < RosettaTest
  track "go"

  def test_joins_code_split_across_files
    same = { "car.go" => <<~CAR, "shop.go" => <<~SHOP }
      package vehicle

      func Wheels() int {
      	return 4
      }
    CAR
      package vehicle

      func Total(items []int) int {
      	return len(items)
      }
    SHOP
    assert_same_representation <<~SOLUTION, same
      package vehicle

      func Wheels() int {
      	return 4
      }

      func Total(items []int) int {
      	return len(items)
      }
    SOLUTION
  end

  def test_joins_files_in_any_order
    solution = { "car.go" => <<~CAR, "shop.go" => <<~SHOP }
      package vehicle

      func Wheels() int {
      	return 4
      }
    CAR
      package vehicle

      func Total(items []int) int {
      	return len(items)
      }
    SHOP
    same = { "basket.go" => <<~BASKET, "vehicle.go" => <<~VEHICLE }
      package vehicle

      func Total(items []int) int {
      	return len(items)
      }
    BASKET
      package vehicle

      func Wheels() int {
      	return 4
      }
    VEHICLE
    assert_same_representation solution, same
  end

  def test_keeps_files_with_different_code_apart
    solution = { "car.go" => <<~CAR, "shop.go" => <<~SHOP }
      package vehicle

      func Wheels() int {
      	return 4
      }
    CAR
      package vehicle

      func Total(items []int) int {
      	return len(items)
      }
    SHOP
    different = { "car.go" => <<~CAR, "shop.go" => <<~SHOP }
      package vehicle

      func Wheels() int {
      	return 4
      }
    CAR
      package vehicle

      func Total(items []int) int {
      	return cap(items)
      }
    SHOP
    refute_same_representation solution, different
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func Run() {
      	start(1)
      	stop(2)
      }
    SOLUTION
      func Run() {
      	stop(2)
      	start(1)
      }
    DIFFERENT
  end

  def test_sorts_declarations
    assert_same_representation <<~SOLUTION, <<~SAME
      func Add(left, right int) int { return left + right }

      type Count int

      const limit = 1

      var total = 2
    SOLUTION
      var total = 2

      const limit = 1

      type Count int

      func Add(left, right int) int { return left + right }
    SAME
  end

  def test_sorts_functions_however_long_they_are
    assert_same_representation <<~SOLUTION, <<~SAME
      func Add(left, right int) int { return left + right }

      func Double(count int) int {
      	result := count * 2
      	return result
      }
    SOLUTION
      func Add(left,
      	right int) int {
      	return left + right
      }

      func Double(count int) int {
      	result := count * 2
      	return result
      }
    SAME
  end

  def test_sorts_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      func Add(left, right int) int { return left + right }

      func Double(count int) int { return count * 2 }
    SOLUTION
      func Double(count int) int { return count * 2 }

      func Add(left, right int) int { return left + right }
    SAME
  end
end
