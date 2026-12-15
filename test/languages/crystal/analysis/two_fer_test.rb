require "test_helper"

class CrystalTwoFerAnalysisTest < RosettaTest
  track "crystal"
  exercise "two-fer"

  def test_allows_an_overload_without_a_default
    assert_comments [], <<~'SOLUTION'
      module TwoFer
        def self.two_fer
          "One for you, one for me."
        end

        def self.two_fer(name)
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name : String = "you") : String
          "One for #{name}, one for me."
        end
      end
    SOLUTION
  end

  def test_uses_a_default_other_than_you
    assert_comments ["crystal.two-fer.incorrect_default_param (actionable)"], <<~'SOLUTION'
      module TwoFer
        def self.two_fer(name = nil)
          "One for #{name || "you"}, one for me."
        end
      end
    SOLUTION
  end

  def test_uses_string_concatenation
    assert_comments ["crystal.two-fer.string_concatenation (actionable)"], <<~SOLUTION
      module TwoFer
        def self.two_fer(name = "you")
          "One for " + name + ", one for me."
        end
      end
    SOLUTION
  end
end
