require "test_helper"

class CrystalCollatzConjectureAnalysisTest < RosettaTest
  track "crystal"
  exercise "collatz-conjecture"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      module CollatzConjecture
        def self.step(number)
          number.even? ? number // 2 : 3 * number + 1
        end
      end
    SOLUTION
  end

  def test_uses_modulo
    assert_comments ["crystal.collatz-conjecture.modulo (informative)"], <<~SOLUTION
      module CollatzConjecture
        def self.step(number)
          number % 2 == 0 ? number // 2 : 3 * number + 1
        end
      end
    SOLUTION
  end
end
