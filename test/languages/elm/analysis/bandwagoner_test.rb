require "test_helper"

class ElmBandwagonerAnalysisTest < RosettaTest
  track "elm"
  exercise "bandwagoner"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      replaceCoach coach team =
          { team | coach = coach }


      rootForTeam : { a | stats : Stats } -> Bool
      rootForTeam { stats } =
          stats.wins > stats.losses
    SOLUTION
  end

  def test_replace_coach_without_record_update
    assert_comments ["elm.bandwagoner.use_record_update_syntax (actionable)"], <<~SOLUTION
      replaceCoach coach team =
          Team team.name coach team.stats
    SOLUTION
  end

  def test_root_for_team_with_a_plain_record_signature
    assert_comments ["elm.bandwagoner.use_extensible_record_signature (essential)"], <<~SOLUTION
      rootForTeam : Team -> Bool
      rootForTeam { stats } =
          stats.wins > stats.losses
    SOLUTION
  end

  def test_root_for_team_without_a_signature
    assert_comments ["elm.bandwagoner.use_extensible_record_signature (essential)"], <<~SOLUTION
      rootForTeam { stats } =
          stats.wins > stats.losses
    SOLUTION
  end
end
