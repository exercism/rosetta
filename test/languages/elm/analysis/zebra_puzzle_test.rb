require "test_helper"

class ElmZebraPuzzleAnalysisTest < RosettaTest
  track "elm"
  exercise "zebra-puzzle"

  def test_drinks_water_returns_a_nationality
    assert_comments ["elm.zebra-puzzle.do_not_hardcode_solution (essential)"], <<~SOLUTION
      drinksWater =
          Just Norwegian
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      drinksWater =
          Just (owner Water solution)


      ownsZebra =
          solve |> Maybe.map .zebra
    SOLUTION
  end

  def test_owns_zebra_returns_a_nationality
    assert_comments ["elm.zebra-puzzle.do_not_hardcode_solution (essential)"], <<~SOLUTION
      ownsZebra =
          Just Japanese
    SOLUTION
  end
end
