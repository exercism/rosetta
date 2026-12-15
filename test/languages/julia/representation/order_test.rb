require "test_helper"

class JuliaRepresentationOrderTest < RosettaTest
  track "julia"

  def test_joins_files_in_any_order
    solution = { "car.jl" => <<~CAR, "shop.jl" => <<~SHOP }
      struct Car end
    CAR
      total(items) = sum(items)
    SHOP
    same = { "basket.jl" => <<~BASKET, "vehicle.jl" => <<~VEHICLE }
      total(items) = sum(items)
    BASKET
      struct Car end
    VEHICLE
    assert_same_representation solution, same
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = (price + tax) * count
    SOLUTION
      total = price + tax * count
    DIFFERENT
  end
end
