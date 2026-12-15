require "test_helper"

class YAMLScriptRepresentationOrderTest < RosettaTest
  track "yamlscript"

  def test_joins_files_in_any_order
    solution = { "car.ys" => <<~CAR, "shop.ys" => <<~SHOP }
      wheels =: 4
    CAR
      defn total(prices): sum(prices)
    SHOP
    same = { "basket.ys" => <<~BASKET, "vehicle.ys" => <<~VEHICLE }
      defn total(prices): sum(prices)
    BASKET
      wheels =: 4
    VEHICLE
    assert_same_representation solution, same
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      defn change(left right): left - right
    SOLUTION
      defn change(left right): right - left
    DIFFERENT
  end
end
