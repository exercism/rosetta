require "test_helper"

class CrystalCrystalHunterAnalysisTest < RosettaTest
  track "crystal"
  exercise "crystal-hunter"

  def test_compares_false_to_the_variable
    assert_comments ["crystal.crystal-hunter.true_false (actionable)"], <<~SOLUTION
      class Rules
        def bonus_points?(power_up_active, touching_bandit)
          false == touching_bandit
        end
      end
    SOLUTION
  end

  def test_compares_false_with_not_equal_to_the_variable
    assert_comments ["crystal.crystal-hunter.true_false (actionable)"], <<~SOLUTION
      class Rules
        def bonus_points?(power_up_active, touching_bandit)
          false != touching_bandit
        end
      end
    SOLUTION
  end

  def test_compares_to_false_with_not_equal
    assert_comments ["crystal.crystal-hunter.true_false (actionable)"], <<~SOLUTION
      class Rules
        def bonus_points?(power_up_active, touching_bandit)
          touching_bandit != false
        end
      end
    SOLUTION
  end

  def test_compares_to_false
    assert_comments ["crystal.crystal-hunter.true_false (actionable)"], <<~SOLUTION
      class Rules
        def bonus_points?(power_up_active, touching_bandit)
          touching_bandit == false
        end
      end
    SOLUTION
  end

  def test_compares_to_true_with_not_equal
    assert_comments ["crystal.crystal-hunter.true_false (actionable)"], <<~SOLUTION
      class Rules
        def bonus_points?(power_up_active, touching_bandit)
          power_up_active != true
        end
      end
    SOLUTION
  end

  def test_compares_to_true
    assert_comments ["crystal.crystal-hunter.true_false (actionable)"], <<~SOLUTION
      class Rules
        def bonus_points?(power_up_active, touching_bandit)
          power_up_active == true
        end
      end
    SOLUTION
  end

  def test_compares_true_to_the_variable
    assert_comments ["crystal.crystal-hunter.true_false (actionable)"], <<~SOLUTION
      class Rules
        def bonus_points?(power_up_active, touching_bandit)
          true == power_up_active
        end
      end
    SOLUTION
  end

  def test_compares_true_with_not_equal_to_the_variable
    assert_comments ["crystal.crystal-hunter.true_false (actionable)"], <<~SOLUTION
      class Rules
        def bonus_points?(power_up_active, touching_bandit)
          true != power_up_active
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Rules
        def bonus_points?(power_up_active, touching_bandit)
          !touching_bandit && power_up_active
        end
      end
    SOLUTION
  end
end
