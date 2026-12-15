require "test_helper"

class ElmBlorkemonCardsAnalysisTest < RosettaTest
  track "elm"
  exercise "blorkemon-cards"

  def test_allows_max_from_basics
    assert_comments [], <<~SOLUTION
      maxPower card other =
          Basics.max card.power other.power
    SOLUTION
  end

  def test_allows_max_passed_to_a_fold
    assert_comments [], <<~SOLUTION
      maxPower card other =
          List.foldl max 0 [ card.power, other.power ]
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      maxPower card other =
          max card.power other.power


      sortByMonsterName cards =
          List.sortBy .monster cards


      expectedWinner card other =
          case compareShinyPower card other of
              GT ->
                  card.monster

              _ ->
                  other.monster
    SOLUTION
  end

  def test_expected_winner_without_case
    assert_comments ["elm.blorkemon-cards.use_case (essential)"], <<~SOLUTION
      expectedWinner card other =
          if compareShinyPower card other == GT then
              card.monster

          else
              other.monster
    SOLUTION
  end

  def test_expected_winner_without_compare_shiny_power
    assert_comments ["elm.blorkemon-cards.use_shiny_power (essential)"], <<~SOLUTION
      expectedWinner card other =
          case compare card.power other.power of
              GT ->
                  card.monster

              _ ->
                  other.monster
    SOLUTION
  end

  def test_max_power_reads_a_field_called_max
    assert_comments ["elm.blorkemon-cards.use_max (essential)"], <<~SOLUTION
      maxPower card other =
          card.max
    SOLUTION
  end

  def test_max_power_reads_a_field_of_a_call_called_max
    assert_comments ["elm.blorkemon-cards.use_max (essential)"], <<~SOLUTION
      maxPower card other =
          (bounds card other).max
    SOLUTION
  end

  def test_max_power_uses_an_accessor_called_max
    assert_comments ["elm.blorkemon-cards.use_max (essential)"], <<~SOLUTION
      maxPower card other =
          List.map .max [ card, other ]
    SOLUTION
  end

  def test_max_power_with_a_let_called_max
    assert_comments ["elm.blorkemon-cards.use_max (essential)"], <<~SOLUTION
      maxPower card other =
          let
              max =
                  card.power
          in
          max
    SOLUTION
  end

  def test_max_power_with_a_parameter_called_max
    assert_comments ["elm.blorkemon-cards.use_max (essential)"], <<~SOLUTION
      maxPower { max } other =
          max
    SOLUTION
  end

  def test_max_power_without_max
    assert_comments ["elm.blorkemon-cards.use_max (essential)"], <<~SOLUTION
      maxPower card other =
          if card.power > other.power then
              card.power

          else
              other.power
    SOLUTION
  end

  def test_sort_by_monster_name_with_sort_with
    assert_comments ["elm.blorkemon-cards.use_sort_by (essential)"], <<~SOLUTION
      sortByMonsterName cards =
          List.sortWith compareNames cards
    SOLUTION
  end
end
