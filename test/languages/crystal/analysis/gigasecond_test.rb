require "test_helper"

class CrystalGigasecondAnalysisTest < RosettaTest
  track "crystal"
  exercise "gigasecond"

  def test_allows_another_power
    assert_comments [], <<~SOLUTION
      module Gigasecond
        def self.from(time)
          time + (2 ** 3).seconds
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      module Gigasecond
        def self.from(time)
          time + 1e9.seconds
        end
      end
    SOLUTION
  end

  def test_uses_a_float_ten_to_the_power_of_nine
    assert_comments [["crystal.gigasecond.pow (informative)", { value: "10.0 ** 9" }]], <<~SOLUTION
      module Gigasecond
        def self.from(time)
          time + (10.0 ** 9).seconds
        end
      end
    SOLUTION
  end

  def test_uses_ten_to_the_power_of_nine
    assert_comments [["crystal.gigasecond.pow (informative)", { value: "10 ** 9" }]], <<~SOLUTION
      module Gigasecond
        def self.from(time)
          time + (10 ** 9).seconds
        end
      end
    SOLUTION
  end
end
