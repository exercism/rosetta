require "test_helper"

class JavaWizardsAndWarriors2AnalysisTest < RosettaTest
  track "java"
  exercise "wizards-and-warriors-2"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class GameMaster {
          String describe(Character character, Destination destination, TravelMethod travelMethod) {
              return describe(character) + describe(travelMethod) + describe(destination);
          }

          String describe(Character character, Destination destination) {
              return describe(character, destination, TravelMethod.WALKING);
          }
      }
    SOLUTION
  end

  def test_repeats_describe_with_three_parameters
    assert_comments ["java.wizards-and-warriors-2.reuse_code_from_describe_three_params (actionable)"], <<~SOLUTION
      class GameMaster {
          String describe(Character character, Destination destination, TravelMethod travelMethod) {
              return "You are a " + character.getCharacterClass();
          }
      }
    SOLUTION
  end

  def test_repeats_describe_with_two_parameters
    assert_comments ["java.wizards-and-warriors-2.reuse_code_from_describe_two_params (actionable)"], <<~SOLUTION
      class GameMaster {
          String describe(Character character, Destination destination) {
              return "You are a " + character.getCharacterClass();
          }
      }
    SOLUTION
  end

  def test_uses_string_format
    assert_comments ["java.general.prefer_string_concatenation (informative)"], <<~SOLUTION
      class GameMaster {
          String describe(Character character) {
              return String.format("You are a level %d %s.", character.getLevel(), character.getCharacterClass());
          }
      }
    SOLUTION
  end
end
