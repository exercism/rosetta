require "test_helper"

class Perl5RepresentationOrderTest < RosettaTest
  track "perl5"

  def test_joins_files_in_any_order
    solution = { "lib/Car.pm" => <<~CAR, "lib/Shop.pm" => <<~SHOP }
      package Car;
      sub wheels { 4 }
    CAR
      package Shop;
      sub total { 1 }
    SHOP
    same = { "lib/Basket.pm" => <<~BASKET, "lib/Vehicle.pm" => <<~VEHICLE }
      package Shop;
      sub total { 1 }
    BASKET
      package Car;
      sub wheels { 4 }
    VEHICLE
    assert_same_representation solution, same
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $first = 1;
      my $second = 2;
    SOLUTION
      my $second = 2;
      my $first = 1;
    DIFFERENT
  end
end
