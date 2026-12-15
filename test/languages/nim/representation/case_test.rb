require "test_helper"

class NimRepresentationCaseTest < RosettaTest
  track "nim"

  def test_ignores_case_after_the_first_letter
    assert_same_representation <<~SOLUTION, <<~SAME
      proc greetAll(names: seq[string]) = discard
      greetAll(@["Ann"])
    SOLUTION
      proc greetall(names: seq[string]) = discard
      gREETALL(@["Ann"])
    SAME
  end

  def test_ignores_case_and_underscores_in_library_names
    assert_same_representation <<~SOLUTION, <<~SAME
      echo toUpper("a")
    SOLUTION
      echo to_upper("a")
    SAME
  end

  def test_ignores_underscores_in_names
    assert_same_representation <<~SOLUTION, <<~SAME
      proc greetAll(names: seq[string]) = discard
      greetAll(@["Ann"])
    SOLUTION
      proc greet_all(names: seq[string]) = discard
      greet_all(@["Ann"])
    SAME
  end

  def test_keeps_case_of_the_first_letter
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo Greet(1)
    SOLUTION
      echo greet(1)
    DIFFERENT
  end
end
