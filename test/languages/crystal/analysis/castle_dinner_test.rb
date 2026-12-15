require "test_helper"

class CrystalCastleDinnerAnalysisTest < RosettaTest
  track "crystal"
  exercise "castle-dinner"

  def test_expected_solution
    assert_comments ["crystal.castle-dinner.uses_or (celebratory)"], <<~SOLUTION
      class CastleDinner
        def self.check_drink?(drink)
          drink.downcase.includes?("i") ? drink : nil
        end

        def self.replace_drink(drink)
          check_drink?(drink) || "Apple juice"
        end
      end
    SOLUTION
  end

  def test_uses_a_conditional_with_check_drink
    assert_comments ["crystal.castle-dinner.use_or (actionable)"], <<~SOLUTION
      class CastleDinner
        def self.check_drink?(drink)
          drink.downcase.includes?("i") ? drink : nil
        end

        def self.replace_drink(drink)
          if check_drink?(drink)
            drink
          else
            "Apple juice"
          end
        end
      end
    SOLUTION
  end

  def test_uses_a_conditional
    expected = [
      [
        "crystal.general.reuse (actionable)",
        { concept: "function", item_1: "CastleDinner.replace_drink", item_2: "CastleDinner.check_drink?" }
      ],
      "crystal.castle-dinner.use_or (actionable)"
    ]
    assert_comments expected, <<~SOLUTION
      class CastleDinner
        def self.check_drink?(drink)
          drink.downcase.includes?("i") ? drink : nil
        end

        def self.replace_drink(drink)
          drink.downcase.includes?("i") ? drink : "Apple juice"
        end
      end
    SOLUTION
  end
end
