require "test_helper"

class RubyLeapAnalysisTest < RosettaTest
  track "ruby"
  exercise "leap"

  def test_allows_date_leap_in_another_class
    assert_comments [], <<~SOLUTION
      class Other
        def self.leap?(year)
          Date.leap?(year)
        end
      end
    SOLUTION
  end

  def test_allows_leap_on_a_date
    assert_comments [], <<~SOLUTION
      class Year
        def self.leap?(year)
          Date.new(year).leap?
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Year
        def self.leap?(year)
          (year % 4).zero? && (year % 100 != 0 || (year % 400).zero?)
        end
      end
    SOLUTION
  end

  def test_uses_date_gregorian_leap
    assert_comments ["ruby.leap.std_lib (actionable)"], <<~SOLUTION
      class Year
        def self.leap?(year)
          Date.gregorian_leap?(year)
        end
      end
    SOLUTION
  end

  def test_uses_date_julian_leap_without_brackets
    assert_comments ["ruby.leap.std_lib (actionable)"], <<~SOLUTION
      class Year
        def self.leap?(year)
          Date.julian_leap? year
        end
      end
    SOLUTION
  end

  def test_uses_date_leap
    assert_comments ["ruby.leap.std_lib (actionable)"], <<~SOLUTION
      class Year
        def self.leap?(year)
          Date.leap?(year)
        end
      end
    SOLUTION
  end
end
