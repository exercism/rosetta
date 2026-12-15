require "test_helper"

class CrystalReverseStringAnalysisTest < RosettaTest
  track "crystal"
  exercise "reverse-string"

  def test_allows_building_the_string
    assert_comments [], <<~SOLUTION
      module ReverseString
        def self.reverse(input)
          input.chars.reduce("") { |reversed, char| char + reversed }
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments ["crystal.reverse-string.reverse (celebratory)"], <<~SOLUTION
      module ReverseString
        def self.reverse(input)
          input.reverse
        end
      end
    SOLUTION
  end
end
