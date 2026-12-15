require "test_helper"

class ElmRolePlayingGameAnalysisTest < RosettaTest
  track "elm"
  exercise "role-playing-game"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      introduce { name } =
          Maybe.withDefault "Mighty Magician" name
    SOLUTION
  end

  def test_introduce_with_a_case_on_the_name
    assert_comments ["elm.role-playing-game.use_withDefault (actionable)"], <<~SOLUTION
      introduce { name } =
          case name of
              Just value ->
                  value

              Nothing ->
                  "Mighty Magician"
    SOLUTION
  end
end
