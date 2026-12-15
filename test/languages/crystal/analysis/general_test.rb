require "test_helper"

class CrystalGeneralAnalysisTest < RosettaTest
  track "crystal"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      module Shop
        def self.total(prices)
          prices.sum
        end
      end
    SOLUTION
  end
end
