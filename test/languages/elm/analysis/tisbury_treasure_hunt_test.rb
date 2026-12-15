require "test_helper"

class ElmTisburyTreasureHuntAnalysisTest < RosettaTest
  track "elm"
  exercise "tisbury-treasure-hunt"

  def test_count_place_treasures_without_tuple_second
    assert_comments ["elm.tisbury-treasure-hunt.use_tuple_second (actionable)"], <<~'SOLUTION'
      countPlaceTreasures place treasures =
          List.length (List.filter (\( _, location ) -> location == place) treasures)
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      specialCaseSwapPossible place treasure location =
          case ( place, treasure ) of
              ( "Abandoned Lighthouse", "Amethyst Octopus" ) ->
                  True

              _ ->
                  False


      treasureLocationMatchesPlaceLocation placeLocation treasureLocation =
          placeLocationToTreasureLocation placeLocation == treasureLocation


      countPlaceTreasures place treasures =
          treasures |> List.map Tuple.second |> List.filter (\location -> location == place) |> List.length
    SOLUTION
  end

  def test_location_match_without_the_conversion
    assert_comments ["elm.tisbury-treasure-hunt.use_placeLocationToTreasureLocation (essential)"], <<~SOLUTION
      treasureLocationMatchesPlaceLocation placeLocation treasureLocation =
          placeLocation == treasureLocation
    SOLUTION
  end

  def test_special_case_swap_without_a_case_on_a_tuple
    assert_comments ["elm.tisbury-treasure-hunt.use_tuple_in_case (essential)"], <<~SOLUTION
      specialCaseSwapPossible place treasure location =
          if place == treasure then
              True

          else
              False
    SOLUTION
  end
end
