require "test_helper"

class PHPRepresentationOrderTest < RosettaTest
  track "php"

  def test_joins_files_in_any_order
    solution = { "Car.php" => <<~CAR, "Shop.php" => <<~SHOP }
      <?php
      class Car
      {
          public static function wheels() { return 4; }
      }
    CAR
      <?php
      class Shop
      {
          public static function total($items) { return array_sum($items); }
      }
    SHOP
    same = { "Basket.php" => <<~BASKET, "Vehicle.php" => <<~VEHICLE }
      <?php
      class Shop
      {
          public static function total($items) { return array_sum($items); }
      }
    BASKET
      <?php
      class Car
      {
          public static function wheels() { return 4; }
      }
    VEHICLE
    assert_same_representation solution, same
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      $total = $left * ($right + $count);
    SOLUTION
      <?php
      $total = $left * $right + $count;
    DIFFERENT
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      <?php
      $first = 1;
      $second = 2;
    SOLUTION
      <?php
      $second = 2;
      $first = 1;
    DIFFERENT
  end
end
