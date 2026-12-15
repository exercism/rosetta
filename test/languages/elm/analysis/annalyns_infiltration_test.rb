require "test_helper"

class ElmAnnalynsInfiltrationAnalysisTest < RosettaTest
  track "elm"
  exercise "annalyns-infiltration"

  def test_allows_can_fast_attack_with_not_after_a_pipe
    assert_comments [], <<~SOLUTION
      canFastAttack knightIsAwake =
          knightIsAwake |> not
    SOLUTION
  end

  def test_allows_can_spy_with_a_helper
    assert_comments [], <<~SOLUTION
      canSpy knightIsAwake archerIsAwake prisonerIsAwake =
          either knightIsAwake archerIsAwake


      either left right =
          left || right
    SOLUTION
  end

  def test_can_fast_attack_without_not
    assert_comments ["elm.annalyns-infiltration.use_bool_operators (essential)"], <<~SOLUTION
      canFastAttack knightIsAwake =
          knightIsAwake == False
    SOLUTION
  end

  def test_can_free_prisoner_without_and_or_or
    assert_comments ["elm.annalyns-infiltration.use_bool_operators (essential)"], <<~SOLUTION
      canFreePrisoner knightIsAwake archerIsAwake prisonerIsAwake petDogIsPresent =
          if petDogIsPresent then
              not archerIsAwake

          else
              False
    SOLUTION
  end

  def test_can_signal_prisoner_without_and_or_or
    assert_comments ["elm.annalyns-infiltration.use_bool_operators (essential)"], <<~SOLUTION
      canSignalPrisoner archerIsAwake prisonerIsAwake =
          if archerIsAwake then
              False

          else
              prisonerIsAwake
    SOLUTION
  end

  def test_can_spy_without_or
    assert_comments ["elm.annalyns-infiltration.use_bool_operators (essential)"], <<~SOLUTION
      canSpy knightIsAwake archerIsAwake prisonerIsAwake =
          if knightIsAwake then
              True

          else
              archerIsAwake
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      canFastAttack knightIsAwake =
          not knightIsAwake


      canSpy knightIsAwake archerIsAwake prisonerIsAwake =
          knightIsAwake || archerIsAwake || prisonerIsAwake


      canSignalPrisoner archerIsAwake prisonerIsAwake =
          not archerIsAwake && prisonerIsAwake


      canFreePrisoner knightIsAwake archerIsAwake prisonerIsAwake petDogIsPresent =
          petDogIsPresent && not archerIsAwake || prisonerIsAwake && not knightIsAwake
    SOLUTION
  end
end
