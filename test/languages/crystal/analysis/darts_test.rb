require "test_helper"

class CrystalDartsAnalysisTest < RosettaTest
  track "crystal"
  exercise "darts"

  def test_expected_solution
    assert_comments ["crystal.darts.uses_hypot (celebratory)"], <<~SOLUTION
      module Darts
        def self.score(x, y)
          distance = Math.hypot(x, y)
          distance <= 1 ? 10 : 0
        end
      end
    SOLUTION
  end

  def test_uses_a_power
    assert_comments ["crystal.darts.hypot (actionable)"], <<~SOLUTION
      module Darts
        def self.score(x, y)
          distance = x ** 2 + y ** 2
          distance <= 1 ? 10 : 0
        end
      end
    SOLUTION
  end

  def test_uses_sqrt
    assert_comments ["crystal.darts.hypot (actionable)"], <<~SOLUTION
      module Darts
        def self.score(x, y)
          distance = Math.sqrt(x * x + y * y)
          distance <= 1 ? 10 : 0
        end
      end
    SOLUTION
  end
end
