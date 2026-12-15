require "test_helper"

class CrystalLeapAnalysisTest < RosettaTest
  track "crystal"
  exercise "leap"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Year
        def self.leap?(year)
          year.divisible_by?(4) && (!year.divisible_by?(100) || year.divisible_by?(400))
        end
      end
    SOLUTION
  end

  def test_uses_a_ternary
    assert_comments ["crystal.leap.do_not_use_if_statement (actionable)"], <<~SOLUTION
      class Year
        def self.leap?(year)
          year.divisible_by?(100) ? year.divisible_by?(400) : year.divisible_by?(4)
        end
      end
    SOLUTION
  end

  def test_uses_an_if_modifier
    assert_comments ["crystal.leap.do_not_use_if_statement (actionable)"], <<~SOLUTION
      class Year
        def self.leap?(year)
          return year.divisible_by?(400) if year.divisible_by?(100)
          year.divisible_by?(4)
        end
      end
    SOLUTION
  end

  def test_uses_if
    assert_comments ["crystal.leap.do_not_use_if_statement (actionable)"], <<~SOLUTION
      class Year
        def self.leap?(year)
          if year.divisible_by?(100)
            year.divisible_by?(400)
          else
            year.divisible_by?(4)
          end
        end
      end
    SOLUTION
  end

  def test_uses_modulo
    assert_comments ["crystal.leap.use-is-divisable_by (informative)"], <<~SOLUTION
      class Year
        def self.leap?(year)
          year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
        end
      end
    SOLUTION
  end

  def test_uses_unless
    assert_comments ["crystal.leap.do_not_use_if_statement (actionable)"], <<~SOLUTION
      class Year
        def self.leap?(year)
          unless year.divisible_by?(100)
            return year.divisible_by?(4)
          end
          year.divisible_by?(400)
        end
      end
    SOLUTION
  end
end
