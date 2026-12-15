require "test_helper"

class ElmTopScorersAnalysisTest < RosettaTest
  track "elm"
  exercise "top-scorers"

  def test_aggregate_scorers_without_a_fold
    assert_comments ["elm.top-scorers.use_foldl_and_updateGoalCountForPlayer (essential)"], <<~SOLUTION
      aggregateScorers players =
          updateGoalCountForPlayer players
    SOLUTION
  end

  def test_aggregate_scorers_without_update_goal_count_for_player
    assert_comments ["elm.top-scorers.use_foldl_and_updateGoalCountForPlayer (essential)"], <<~'SOLUTION'
      aggregateScorers players =
          List.foldl (\player scorers -> scorers) Dict.empty players
    SOLUTION
  end

  def test_combine_games_without_dict_merge
    assert_comments ["elm.top-scorers.use_merge (essential)"], <<~SOLUTION
      combineGames left right =
          Dict.union left right
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      removeInsignificantPlayers goals scorers =
          Dict.filter (\_ count -> count >= goals) scorers


      resetPlayerGoalCount player scorers =
          Dict.insert player 0 scorers


      formatPlayers scorers =
          Dict.keys scorers |> String.join ", "


      combineGames left right =
          Dict.merge Dict.insert add Dict.insert left right Dict.empty


      aggregateScorers players =
          List.foldl updateGoalCountForPlayer Dict.empty players


      formatPlayer player scorers =
          Dict.get player scorers |> Maybe.withDefault 0 |> String.fromInt
    SOLUTION
  end

  def test_format_player_with_a_case_on_the_count
    assert_comments ["elm.top-scorers.use_withDefault (essential)"], <<~SOLUTION
      formatPlayer player scorers =
          case Dict.get player scorers of
              Just count ->
                  String.fromInt count

              Nothing ->
                  "0"
    SOLUTION
  end

  def test_format_players_with_list_sort
    assert_comments ["elm.top-scorers.dont_use_sort (essential)"], <<~SOLUTION
      formatPlayers scorers =
          Dict.keys scorers |> List.sort |> String.join ", "
    SOLUTION
  end

  def test_remove_insignificant_players_without_dict_filter
    assert_comments ["elm.top-scorers.use_filter (essential)"], <<~SOLUTION
      removeInsignificantPlayers goals scorers =
          Dict.fromList (Dict.toList scorers)
    SOLUTION
  end

  def test_reset_player_goal_count_without_dict_insert
    assert_comments ["elm.top-scorers.use_insert (essential)"], <<~SOLUTION
      resetPlayerGoalCount player scorers =
          Dict.update player (always (Just 0)) scorers
    SOLUTION
  end
end
