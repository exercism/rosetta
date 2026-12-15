require "test_helper"

class JavaWizardsAndWarriorsAnalysisTest < RosettaTest
  track "java"
  exercise "wizards-and-warriors"

  def test_allows_no_override_in_fighter
    assert_comments [], <<~SOLUTION
      class Fighter {
          public String toString() {
              return "Fighter";
          }
      }
    SOLUTION
  end

  def test_allows_no_override_on_other_methods
    assert_comments [], <<~SOLUTION
      class Wizard extends Fighter {
          void prepareSpell() {
          }
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Warrior extends Fighter {
          @Override
          public String toString() {
              return "Fighter is a Warrior";
          }

          @Override
          int getDamagePoints(Fighter fighter) {
              return fighter.isVulnerable() ? 10 : 6;
          }
      }
    SOLUTION
  end

  def test_leaves_in_todo_comment
    assert_comments ["java.general.remove_todo_comments (actionable)"], <<~SOLUTION
      class Wizard extends Fighter {
          // TODO: implement the Wizard class
      }
    SOLUTION
  end

  def test_no_override_on_get_damage_points
    assert_comments ["java.wizards-and-warriors.use_override_annotation (informative)"], <<~SOLUTION
      class Warrior extends Fighter {
          int getDamagePoints(Fighter fighter) {
              return 6;
          }
      }
    SOLUTION
  end

  def test_no_override_on_is_vulnerable
    assert_comments ["java.wizards-and-warriors.use_override_annotation (informative)"], <<~SOLUTION
      class Wizard extends Fighter {
          boolean isVulnerable() {
              return true;
          }
      }
    SOLUTION
  end

  def test_no_override_on_to_string
    assert_comments ["java.wizards-and-warriors.use_override_annotation (informative)"], <<~SOLUTION
      class Wizard extends Fighter {
          public String toString() {
              return "Fighter is a Wizard";
          }
      }
    SOLUTION
  end
end
