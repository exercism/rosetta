require "test_helper"

# The fixtures are a dfn with comments, a dfn with names and brackets that
# only group, and a traditional function with control structures. The tests
# of each stage are in test/languages/dyalog_apl/.
class DyalogAplTest < RosettaTest
  extend UpstreamTests

  track "dyalog-apl"

  DEVIATIONS = {}.freeze

  upstream_tests ".aplf", deviations: DEVIATIONS

  def test_comments_and_layout_are_ignored
    commented = <<~APL
      Leap←{
          ⍝ A year is a leap year if it divides by 4, but not by 100, unless it divides by 400.
          ≠/0=4 100 400|⍵ ⍝ An odd number of these divide ⍵.
      }
    APL
    assert_same_representation commented, "Leap←{≠/0=4 100 400|⍵}\n"
  end

  def test_names_the_solution_defines_are_renamed
    first = "Hamming←{\n    different←⍺≠⍵\n    +/different\n}\n"
    second = "Distance←{\n    d←⍺≠⍵ ⋄ +/d\n}\n"
    assert_same_representation first, second
  end

  def test_brackets_that_only_group_are_ignored
    assert_same_representation "TwoFer←{('One for '),⍵,(', one for me.')}\n", "TwoFer←{'One for ',⍵,', one for me.'}\n"
  end

  def test_a_namespace_and_its_functions_are_renamed
    first = ":Namespace HighScores\n    Latest←{⊃⌽⍵}\n    PersonalBest←{⌈/⍵}\n:EndNamespace\n"
    second = ":namespace Scores\n    Last←{⊃⌽⍵}\n    Best←{⌈/⍵}\n:endnamespace\n"
    assert_same_representation first, second
  end

  def test_names_from_outside_are_kept
    refute_same_representation "F←{⎕UCS ⍵}\n", "F←{⎕C ⍵}\n"
    refute_same_representation "F←{#.A ⍵}\n", "F←{#.B ⍵}\n"
  end

  def test_things_that_must_stay_apart
    refute_same_representation "F←{+/⍵}\n", "F←{×/⍵}\n"
    refute_same_representation "F←{⍺+⍵}\n", "F←{⍵+⍺}\n"
    refute_same_representation "F←{'One for ',⍵}\n", "F←{'Two for ',⍵}\n"
    refute_same_representation "F←{4 100 400|⍵}\n", "F←{4 100 401|⍵}\n"
    refute_same_representation "F←{(1+⍵)×2}\n", "F←{1+⍵×2}\n"
    refute_same_representation "F←{⍵=0:1 ⋄ 2}\n", "F←{⍵=0:2 ⋄ 1}\n"
    refute_same_representation "F←{+/⍵}\n", " r←F x\n r←+/x\n"
  end

  def test_a_test_file_is_ignored
    solution = { "Leap.aplf" => "Leap←{≠/0=4 100 400|⍵}\n" }
    tests = { "Leap_tests.apln" => ":Namespace Leap_tests\n    test_a←{1 Expect Leap 2000}\n:EndNamespace\n" }
    with_tests = Rosetta::RepresentSolution.(track, solution.merge(tests))
    assert_equal Rosetta::RepresentSolution.(track, solution).representation, with_tests.representation
  end

  def test_a_solution_that_does_not_parse_gets_no_representation
    assert_parse_error "Leap←{≠/0=4 100 400|⍵\n"
  end
end
